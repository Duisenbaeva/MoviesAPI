//
//  ViewController.swift
//  MoviesAPI
//
//  Created by diana on 13.11.2025.
//

import UIKit

class ViewController: UITableViewController {

    
    let reuseIdentifier = "MovieCell"
    
    var movies: [Movies]? {
        didSet {
            print("movies was set ")
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTableView()
        
        let movieManager = MovieManager()
        movieManager.fetchMovies{ (movies) in
            DispatchQueue.main.async { [self] in
                navigationItem.title = movies.title

            }
            self.movies = movies.movies
            
        }
    }

    
    func configureTableView() {
        tableView.backgroundColor = .lightGray
        tableView.tableFooterView = UIView()
    }

}

extension ViewController {
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: reuseIdentifier, for: indexPath)
        
        return cell
    }
}

