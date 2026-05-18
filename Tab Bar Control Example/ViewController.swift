//
//  ViewController.swift
//  Tab Bar Control Example
//
//  Created by Samyack on 16/04/26.
//

import UIKit

class ViewController: UIViewController {

    @IBAction func startButton(_ sender: UIButton) {
        
    }
    @IBOutlet weak var alarmTabelViewOutlet: UITableView!
    let citiesList: [String] = ["Mumbai","London","New York","Paris","Tokyo"]

    let alarmList: [String] = ["05 : 00 AM","06 : 00 AM","07 : 00 PM","05 : 30 PM"]

    override func viewDidLoad() {
        super.viewDidLoad()

    }

}

extension ViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == alarmTabelViewOutlet {
              return alarmList.count
          } else {
              return citiesList.count
          }

    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        var returnEle = UITableViewCell()
        if tableView == alarmTabelViewOutlet {
            let cell = tableView.dequeueReusableCell(withIdentifier: "AlarmsCell") as! AlarmsTableViewCell
            cell.setAlarm.text = alarmList[indexPath.row]
            returnEle = cell
        }
        else {
            let wC = tableView.dequeueReusableCell(withIdentifier: "WorldClockTbCell") as! WorldClockTableViewCell
            wC.cityLabel.text = citiesList[indexPath.row]
            returnEle = wC
        }
        return returnEle
    }
    
}
