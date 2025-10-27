import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var progressView: UIView!
    
  
    let eggTimes = ["Soft":5 ,"Medium":7 ,"Hard":12]
    var second:Timer?
    var count = 0
    @IBOutlet weak var eggSituation: UILabel!
    @IBAction func hardnessSelected(_ sender: UIButton) {
        second?.invalidate()
        if let hardness = sender.currentTitle {
            count = eggTimes[hardness]!
                   second = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(self.countdown), userInfo: nil, repeats: true)
               } else {
                   print("Invalid egg type")
               }
    }
    @objc func countdown(){
        if count > 0 {
            print("\(count) seconds.")
            count -= 1
            progressView.
            
        }
        else{
            second?.invalidate()
            print("the timer was ended")
            eggSituation.text = "It is Done!"
        }
    }
     
    
    
    
    
}