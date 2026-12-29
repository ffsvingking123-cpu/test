import UIKit
import SceneKit

final class GameViewController: UIViewController {
    private let sceneView = SCNView()
    private let boxNode = SCNNode()
    private let colors: [UIColor] = [.systemGreen, .systemCyan, .systemOrange, .systemPink]
    private var colorIndex = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        sceneView.frame = view.bounds
        sceneView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        sceneView.allowsCameraControl = true
        sceneView.autoenablesDefaultLighting = true
        sceneView.backgroundColor = .black
        view.addSubview(sceneView)

        let scene = SCNScene()
        let box = SCNBox(width: 1.2, height: 1.2, length: 1.2, chamferRadius: 0.12)
        box.firstMaterial?.diffuse.contents = colors[colorIndex]
        boxNode.geometry = box
        scene.rootNode.addChildNode(boxNode)

        let spin = SCNAction.repeatForever(
            SCNAction.rotateBy(x: 0.8, y: 1.2, z: 0, duration: 2.0)
        )
        boxNode.runAction(spin)

        sceneView.scene = scene

        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        sceneView.addGestureRecognizer(tap)
    }

    @objc private func handleTap() {
        colorIndex = (colorIndex + 1) % colors.count
        boxNode.geometry?.firstMaterial?.diffuse.contents = colors[colorIndex]
    }
}
