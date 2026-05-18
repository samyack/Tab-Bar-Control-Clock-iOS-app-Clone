//
//  WorldClockTableViewCell.swift
//  Tab Bar Control Example
//
//  Created by Samyack on 17/04/26.
//

import UIKit

class WorldClockTableViewCell: UITableViewCell {

   
    
    @IBOutlet weak var cityLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func startBtn(_ sender: UIButton) {
        
    }
}
