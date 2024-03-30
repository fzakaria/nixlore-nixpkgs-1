From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sportstracker: init at 8.0.1
Date: Sat, 30 Mar 2024 11:28:03 +0000
Message-ID: <300075.c2028019771@nixpkgs.nixlore.dev>
In-Reply-To: <300075@nixpkgs.nixlore.dev>
References: <300075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300075#issuecomment-2028019771
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it launch but I can't say it works nicely.
When I try to open a file here is what I get 
![image](https://github.com/NixOS/nixpkgs/assets/464782/e03d395c-7cce-4595-80e5-7a56d9d488f1)

In terminal here is what it says : 
```

[nix-shell:~]$ SportsTracker
2024-03-30 12:26:08 INFOS de.saring.sportstracker.gui.STDocumentImpl loadOptions Loading application options... 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.gui.STControllerImpl$LoadTask call Loading application data... 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.gui.STDocumentImpl readApplicationData Reading application data 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.storage.db.DbStorage openDatabase Opening database jdbc:sqlite:/home/thatoo/.sportstracker/sportstracker.sqlite 
SLF4J: Failed to load class "org.slf4j.impl.StaticLoggerBinder".
SLF4J: Defaulting to no-operation (NOP) logger implementation
SLF4J: See http://www.slf4j.org/codes.html#StaticLoggerBinder for further details.
2024-03-30 12:26:09 INFOS de.saring.sportstracker.storage.db.DbStorage createSchema Creating database schema 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.gui.STDocumentImpl readApplicationData Opened SQLite database in 513 msec 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.storage.db.AbstractRepository readAll Reading all SportType entries 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.storage.db.ExerciseRepository readAll Reading all Exercises 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.storage.db.AbstractRepository readAll Reading all Note entries 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.storage.db.AbstractRepository readAll Reading all Weight entries 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.gui.STDocumentImpl readApplicationData Loaded all data in 6 msec 
2024-03-30 12:26:09 INFOS de.saring.sportstracker.gui.STDocumentImpl importApplicationDataFromXml Importing application data from XML 
2024-03-30 12:26:10 INFOS de.saring.sportstracker.storage.db.DbStorage importExistingApplicationData Importing existing application data to database 
2024-03-30 12:26:10 INFOS de.saring.sportstracker.storage.db.DbStorage commitChanges Committing database changes 
2024-03-30 12:26:10 INFOS de.saring.sportstracker.storage.db.AbstractRepository readAll Reading all SportType entries 
2024-03-30 12:26:10 INFOS de.saring.sportstracker.storage.db.ExerciseRepository readAll Reading all Exercises 
2024-03-30 12:26:10 INFOS de.saring.sportstracker.storage.db.AbstractRepository readAll Reading all Note entries 
2024-03-30 12:26:10 INFOS de.saring.sportstracker.storage.db.AbstractRepository readAll Reading all Weight entries 
2024-03-30 12:26:20 INFOS de.saring.sportstracker.gui.STControllerImpl onOpenHrmFile Opening HRM file '/home/Sport/Garmin/ACTIVITY/87KJ3909.FIT' in ExerciseViewer... 
2024-03-30 12:26:39 INFOS de.saring.sportstracker.gui.update.STUpdateChecker checkForUpdates Checking for SportsTracker updates... 
Killed
```
