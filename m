From: "jptrzy" <jptrzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Launcher gog's games won't install
Date: Fri, 20 Oct 2023 18:31:11 +0000
Message-ID: <262299.c1773208335@nixpkgs.nixlore.dev>
In-Reply-To: <262299@nixpkgs.nixlore.dev>
References: <262299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262299#issuecomment-1773208335
X-GitHub-Login: jptrzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
(14:59:02) INFO:    [Legendary]:        Legendary location: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/legendary
(14:59:02) INFO:    [Gog]:              GOGDL location: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl
(14:59:02) INFO:    [Connection]:       Connectivity: check-online
(14:59:02) INFO:    [Connection]:       Pinging external endpoints
(14:59:02) INFO:    [Backend]:          DRM modules disabled for nixpkgs
(14:59:03) WARNING: [Backend]:          Failed to register protocol with OS.
(14:59:03) INFO:    [Legendary]:        Running command: XDG_CONFIG_HOME=/home/jp3/.config/heroic/legendaryConfig /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/legendary --version
(14:59:03) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json --version
(14:59:03) INFO:    [Nile]:             Running command: XDG_CONFIG_HOME=/home/jp3/.config/heroic/nile_config /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/nile --version
(14:59:03) INFO:    [Connection]:       Connectivity: online
(14:59:03) INFO:    [Backend]:          User Not Found, removing it from Store
(14:59:03) ERROR:   [Gog]:              Unable to syncQueued playtime, userData not present
(14:59:03) INFO:    [Backend]:          Loading Screen Ready
(14:59:03) INFO:    [Backend]:          Frontend Ready
(14:59:03) INFO:    [Backend]:          AreWeAntiCheatYet data downloaded
(14:59:04) INFO:    [Backend]:          Checking for new Heroic Updates
(14:59:04) INFO:    [Backend]:          Checking for current version changelog
(14:59:04) INFO:    [Backend]:          
System Information:
CPU: 4x Intel(R) Core(TM) i5-7200U CPU @ 2.50GHz
Memory: 16.67 GB (used: 1.48 GB)
GPUs:
  GPU 0:
    Name: undefined undefined
    IDs: D=0 V=0 SD=undefined SV=undefined
    Driver: undefined
OS: NixOS 23.05 (Stoat) (linux)

The current system is not a Steam Deck
We are not running inside a Flatpak container

Software Versions:
  Heroic: 2.9.2 Boa Hancock
  Legendary: 0.20.33 Undue Alarm
  gogdl: 0.7.3
  Nile: 1.0.0 Jonathan Joestar

(14:59:04) ERROR:   [Backend]:          Error when checking for Heroic updates Error: Request failed with status code 403
    at createError (/nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/node_modules/axios/lib/core/createError.js:16:15)
    at settle (/nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/node_modules/axios/lib/core/settle.js:17:12)
    at IncomingMessage.handleStreamEnd (/nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/node_modules/axios/lib/adapters/http.js:322:11)
    at IncomingMessage.emit (node:events:525:35)
    at endReadableNT (node:internal/streams/readable:1359:12)
    at process.processTicksAndRejections (node:internal/process/task_queues:82:21)
(14:59:04) ERROR:   [Backend]:          Error when checking for current Heroic changelog
(14:59:05) INFO:    [Winetricks]:       Downloading Winetricks
(14:59:08) INFO:    [Backend]:          Starting the Download Queue
(14:59:26) INFO:    [Gog]:              Logging using GOG credentials
(14:59:26) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth --code <redacted>
(14:59:27) INFO:    [Gog]:              Login Successful
(14:59:27) INFO:    [Gog]:              Checking if login is valid
(14:59:27) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(14:59:28) INFO:    [Gog]:              Saved username to config file
(14:59:28) INFO:    [Frontend]:         Refreshing gog Library
(14:59:28) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(14:59:28) INFO:    [Gog]:              Getting GOG library
(14:59:28) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(14:59:34) INFO:    [Backend]:          Checking for current version changelog
(15:00:45) INFO:    [Gog]:              Saved games data
(15:00:50) INFO:    [ExtraGameInfo]:    Getting ExtraGameInfo data for Dead Cells
(15:00:50) INFO:    [ExtraGameInfo]:    Getting PCGamingWiki data for Dead Cells
(15:00:50) INFO:    [ExtraGameInfo]:    Getting HowLongToBeat data for Dead Cells
(15:00:50) INFO:    [ExtraGameInfo]:    Getting GamesDB data for Dead Cells
(15:00:50) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:00:50) INFO:    [ExtraGameInfo]:    Getting ExtraGameInfo data for Dead Cells
(15:00:50) INFO:    [ExtraGameInfo]:    Getting PCGamingWiki data for Dead Cells
(15:00:50) INFO:    [ExtraGameInfo]:    Getting HowLongToBeat data for Dead Cells
(15:00:50) INFO:    [ExtraGameInfo]:    Getting GamesDB data for Dead Cells
(15:00:50) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:00:50) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:00:51) INFO:    [Gog]:              Getting game metadata: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json info 1237807960 --token <redacted> --lang=en-US --os windows
(15:00:51) INFO:    [Gog]:              Getting game metadata: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json info 1237807960 --token <redacted> --lang=en-US --os windows
(15:00:52) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:00:52) DEBUG:   [Backend]:          {"free":28093771776,"diskSize":232918568960,"message":"26.16 GiB / 216.92 GiB","validPath":true}
(15:00:52) INFO:    [Gog]:              Getting game metadata: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json info 1237807960 --token <redacted> --lang=en-US --os windows
(15:01:07) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:01:07) DEBUG:   [Backend]:          {"free":28092215296,"diskSize":232918568960,"message":"26.16 GiB / 216.92 GiB","validPath":true}
(15:01:07) INFO:    [Gog]:              Getting game metadata: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json info 1237807960 --token <redacted> --lang=en-US --os windows
(15:01:10) ERROR:   [ExtraGameInfo]:    Was not able to get HowLongToBeat data for Dead Cells Error: Error: timeout of 20000ms exceeded
    at HltbSearch.<anonymous> (/nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/node_modules/howlongtobeat/dist/main/hltbsearch.js:96:27)
    at Generator.throw (<anonymous>)
    at rejected (/nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/node_modules/howlongtobeat/dist/main/hltbsearch.js:5:65)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
(15:01:10) ERROR:   [ExtraGameInfo]:    Was not able to get HowLongToBeat data for Dead Cells Error: Error: timeout of 20000ms exceeded
    at HltbSearch.<anonymous> (/nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/node_modules/howlongtobeat/dist/main/hltbsearch.js:96:27)
    at Generator.throw (<anonymous>)
    at rejected (/nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/node_modules/howlongtobeat/dist/main/hltbsearch.js:5:65)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
(15:01:12) DEBUG:   [Backend]:          {"free":28091322368,"diskSize":232918568960,"message":"26.16 GiB / 216.92 GiB","validPath":true}
(15:01:24) DEBUG:   [Backend]:          {"free":28090720256,"diskSize":232918568960,"message":"26.16 GiB / 216.92 GiB","validPath":true}
(15:01:24) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:01:24) INFO:    [DownloadManager]:  Dead Cells  was added to the download queue.
(15:01:24) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:01:24) INFO:    [Backend]:          Preventing machine to sleep
(15:01:24) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:01:24) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:01:24) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:01:24) DEBUG:   [Backend]:          ProtonDB data for 588650 {"bestReportedTier":"platinum","confidence":"strong","score":0.91,"tier":"platinum","total":72,"trendingTier":"platinum"}
(15:01:24) INFO:    [Gog]:              Installing 1237807960: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json download 1237807960 --platform linux --path=/home/jp3/Games --token <redacted> --with-dlcs --lang=en
(15:01:24) DEBUG:   [Gog]:              Logging to file "/home/jp3/.config/heroic/GamesConfig/1237807960.log"
(15:01:24) DEBUG:   [Backend]:          ProtonDB data for 588650 {"bestReportedTier":"platinum","confidence":"strong","score":0.91,"tier":"platinum","total":72,"trendingTier":"platinum"}
(15:01:24) DEBUG:   [Backend]:          SteamDeck data for 588650 {"success":1,"results":{"appid":588650,"resolved_category":3,"resolved_items":[{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_DefaultControllerConfigFullyFunctional"},{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_ControllerGlyphsMatchDeckDevice"},{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_InterfaceTextIsLegible"},{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_DefaultConfigurationIsPerformant"}],"steam_deck_blog_url":"https://steamcommunity.com/games/588650/announcements/detail/3191371430384129459","search_id":null}}
(15:01:24) DEBUG:   [Backend]:          SteamDeck data for 588650 {"success":1,"results":{"appid":588650,"resolved_category":3,"resolved_items":[{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_DefaultControllerConfigFullyFunctional"},{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_ControllerGlyphsMatchDeckDevice"},{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_InterfaceTextIsLegible"},{"display_type":4,"loc_token":"#SteamDeckVerified_TestResult_DefaultConfigurationIsPerformant"}],"steam_deck_blog_url":"https://steamcommunity.com/games/588650/announcements/detail/3191371430384129459","search_id":null}}
(15:01:32) INFO:    [Gog]:              Progress for Dead Cells: 0%/0.00MB/00:00:00 Down: 0MB/s / Disk: 0MB/s
(15:01:35) INFO:    [Gog]:              Progress for Dead Cells: 0.1%/0.00MB/00:00:00 Down: 1.88MB/s / Disk: 1.88MB/s
(15:01:36) INFO:    [Gog]:              Progress for Dead Cells: 0.3%/9.42MB/00:22:11 Down: 3.76MB/s / Disk: 3.76MB/s
(15:01:37) INFO:    [Gog]:              Progress for Dead Cells: 0.5%/15.07MB/00:16:36 Down: 3.76MB/s / Disk: 3.76MB/s
(15:01:38) INFO:    [Gog]:              Progress for Dead Cells: 0.8%/20.73MB/00:12:24 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:39) INFO:    [Gog]:              Progress for Dead Cells: 1.1%/26.38MB/00:10:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:40) INFO:    [Gog]:              Progress for Dead Cells: 1.4%/32.03MB/00:09:24 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:41) INFO:    [Gog]:              Progress for Dead Cells: 1.7%/39.57MB/00:08:41 Down: 7.53MB/s / Disk: 7.53MB/s
(15:01:42) INFO:    [Gog]:              Progress for Dead Cells: 2.1%/45.22MB/00:07:46 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:43) INFO:    [Gog]:              Progress for Dead Cells: 2.4%/52.76MB/00:07:27 Down: 7.53MB/s / Disk: 7.53MB/s
(15:01:44) INFO:    [Gog]:              Progress for Dead Cells: 2.8%/58.41MB/00:06:57 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:45) INFO:    [Gog]:              Progress for Dead Cells: 3.1%/64.06MB/00:06:46 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:46) INFO:    [Gog]:              Progress for Dead Cells: 3.4%/69.71MB/00:06:38 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:47) INFO:    [Gog]:              Progress for Dead Cells: 3.7%/77.25MB/00:06:30 Down: 7.53MB/s / Disk: 7.53MB/s
(15:01:48) INFO:    [Gog]:              Progress for Dead Cells: 4.1%/82.90MB/00:06:14 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:49) INFO:    [Gog]:              Progress for Dead Cells: 4.4%/88.55MB/00:06:09 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:50) INFO:    [Gog]:              Progress for Dead Cells: 4.7%/96.09MB/00:06:05 Down: 7.53MB/s / Disk: 7.53MB/s
(15:01:51) INFO:    [Gog]:              Progress for Dead Cells: 5.1%/103.63MB/00:05:53 Down: 7.53MB/s / Disk: 7.53MB/s
(15:01:52) INFO:    [Gog]:              Progress for Dead Cells: 5.5%/109.28MB/00:05:44 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:53) INFO:    [Gog]:              Progress for Dead Cells: 5.8%/116.82MB/00:05:41 Down: 7.53MB/s / Disk: 7.53MB/s
(15:01:54) INFO:    [Gog]:              Progress for Dead Cells: 6.2%/122.47MB/00:05:33 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:55) INFO:    [Gog]:              Progress for Dead Cells: 6.5%/130.00MB/00:05:31 Down: 7.53MB/s / Disk: 7.53MB/s
(15:01:56) INFO:    [Gog]:              Progress for Dead Cells: 6.9%/135.66MB/00:05:24 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:57) INFO:    [Gog]:              Progress for Dead Cells: 7.2%/141.31MB/00:05:22 Down: 5.65MB/s / Disk: 5.65MB/s
(15:01:58) INFO:    [Gog]:              Progress for Dead Cells: 7.5%/148.85MB/00:05:21 Down: 7.54MB/s / Disk: 7.54MB/s
(15:01:59) INFO:    [Gog]:              Progress for Dead Cells: 7.9%/154.50MB/00:05:15 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:00) INFO:    [Gog]:              Progress for Dead Cells: 8.2%/160.15MB/00:05:13 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:01) INFO:    [Gog]:              Progress for Dead Cells: 8.5%/167.69MB/00:05:12 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:02) INFO:    [Gog]:              Progress for Dead Cells: 8.9%/173.34MB/00:05:07 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:03) INFO:    [Gog]:              Progress for Dead Cells: 9.2%/178.99MB/00:05:06 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:04) INFO:    [Gog]:              Progress for Dead Cells: 9.5%/184.64MB/00:05:05 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:05) INFO:    [Gog]:              Progress for Dead Cells: 9.8%/190.30MB/00:05:04 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:06) INFO:    [Gog]:              Progress for Dead Cells: 10.1%/197.83MB/00:05:02 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:07) INFO:    [Gog]:              Progress for Dead Cells: 10.5%/203.49MB/00:04:58 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:08) INFO:    [Gog]:              Progress for Dead Cells: 10.8%/211.02MB/00:04:57 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:09) INFO:    [Gog]:              Progress for Dead Cells: 11.2%/216.67MB/00:04:53 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:10) INFO:    [Gog]:              Progress for Dead Cells: 11.5%/222.33MB/00:04:52 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:11) INFO:    [Gog]:              Progress for Dead Cells: 11.8%/229.86MB/00:04:51 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:12) INFO:    [Gog]:              Progress for Dead Cells: 12.2%/235.52MB/00:04:48 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:13) INFO:    [Gog]:              Progress for Dead Cells: 12.5%/241.17MB/00:04:47 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:14) INFO:    [Gog]:              Progress for Dead Cells: 12.8%/248.70MB/00:04:46 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:15) INFO:    [Gog]:              Progress for Dead Cells: 13.2%/254.36MB/00:04:43 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:16) INFO:    [Gog]:              Progress for Dead Cells: 13.5%/261.89MB/00:04:42 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:17) INFO:    [Gog]:              Progress for Dead Cells: 13.9%/267.55MB/00:04:39 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:18) INFO:    [Gog]:              Progress for Dead Cells: 14.2%/273.20MB/00:04:38 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:19) INFO:    [Gog]:              Progress for Dead Cells: 14.5%/280.73MB/00:04:37 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:20) INFO:    [Gog]:              Progress for Dead Cells: 14.9%/286.39MB/00:04:34 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:21) INFO:    [Gog]:              Progress for Dead Cells: 15.2%/292.04MB/00:04:33 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:22) INFO:    [Gog]:              Progress for Dead Cells: 15.5%/299.58MB/00:04:32 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:23) INFO:    [Gog]:              Progress for Dead Cells: 15.9%/305.23MB/00:04:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:24) INFO:    [Gog]:              Progress for Dead Cells: 16.2%/310.88MB/00:04:29 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:25) INFO:    [Gog]:              Progress for Dead Cells: 16.5%/318.42MB/00:04:28 Down: 7.54MB/s / Disk: 7.54MB/s
(15:02:26) INFO:    [Gog]:              Progress for Dead Cells: 16.9%/324.07MB/00:04:25 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:27) INFO:    [Gog]:              Progress for Dead Cells: 17.2%/329.72MB/00:04:25 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:28) INFO:    [Gog]:              Progress for Dead Cells: 17.5%/335.37MB/00:04:24 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:29) INFO:    [Gog]:              Progress for Dead Cells: 17.8%/342.91MB/00:04:23 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:30) INFO:    [Gog]:              Progress for Dead Cells: 18.2%/348.56MB/00:04:20 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:31) INFO:    [Gog]:              Progress for Dead Cells: 18.5%/354.22MB/00:04:20 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:32) INFO:    [Gog]:              Progress for Dead Cells: 18.8%/359.87MB/00:04:19 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:33) INFO:    [Gog]:              Progress for Dead Cells: 19.1%/365.52MB/00:04:18 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:34) INFO:    [Gog]:              Progress for Dead Cells: 19.4%/371.17MB/00:04:17 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:35) INFO:    [Gog]:              Progress for Dead Cells: 19.7%/376.83MB/00:04:17 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:36) INFO:    [Gog]:              Progress for Dead Cells: 20%/382.48MB/00:04:16 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:37) INFO:    [Gog]:              Progress for Dead Cells: 20.3%/388.13MB/00:04:15 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:38) INFO:    [Gog]:              Progress for Dead Cells: 20.6%/395.67MB/00:04:14 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:39) INFO:    [Gog]:              Progress for Dead Cells: 21%/401.32MB/00:04:12 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:40) INFO:    [Gog]:              Progress for Dead Cells: 21.3%/406.97MB/00:04:11 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:41) INFO:    [Gog]:              Progress for Dead Cells: 21.6%/412.62MB/00:04:10 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:42) INFO:    [Gog]:              Progress for Dead Cells: 21.9%/418.28MB/00:04:09 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:43) INFO:    [Gog]:              Progress for Dead Cells: 22.2%/423.93MB/00:04:09 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:44) INFO:    [Gog]:              Progress for Dead Cells: 22.5%/429.58MB/00:04:08 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:45) INFO:    [Gog]:              Progress for Dead Cells: 22.8%/437.12MB/00:04:07 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:46) INFO:    [Gog]:              Progress for Dead Cells: 23.2%/442.77MB/00:04:05 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:47) INFO:    [Gog]:              Progress for Dead Cells: 23.5%/448.42MB/00:04:04 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:48) INFO:    [Gog]:              Progress for Dead Cells: 23.8%/454.07MB/00:04:03 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:49) INFO:    [Gog]:              Progress for Dead Cells: 24.1%/459.73MB/00:04:02 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:50) INFO:    [Gog]:              Progress for Dead Cells: 24.4%/465.38MB/00:04:01 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:51) INFO:    [Gog]:              Progress for Dead Cells: 24.7%/471.03MB/00:04:01 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:52) INFO:    [Gog]:              Progress for Dead Cells: 25%/478.57MB/00:04:00 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:53) INFO:    [Gog]:              Progress for Dead Cells: 25.4%/484.22MB/00:03:58 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:54) INFO:    [Gog]:              Progress for Dead Cells: 25.7%/489.87MB/00:03:57 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:55) INFO:    [Gog]:              Progress for Dead Cells: 26%/495.53MB/00:03:56 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:56) INFO:    [Gog]:              Progress for Dead Cells: 26.3%/503.06MB/00:03:55 Down: 7.53MB/s / Disk: 7.53MB/s
(15:02:57) INFO:    [Gog]:              Progress for Dead Cells: 26.7%/508.71MB/00:03:53 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:58) INFO:    [Gog]:              Progress for Dead Cells: 27%/514.37MB/00:03:52 Down: 5.65MB/s / Disk: 5.65MB/s
(15:02:59) INFO:    [Gog]:              Progress for Dead Cells: 27.3%/520.02MB/00:03:51 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:00) INFO:    [Gog]:              Progress for Dead Cells: 27.6%/525.67MB/00:03:51 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:01) INFO:    [Gog]:              Progress for Dead Cells: 27.9%/531.32MB/00:03:50 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:02) INFO:    [Gog]:              Progress for Dead Cells: 28.2%/536.98MB/00:03:49 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:03) INFO:    [Gog]:              Progress for Dead Cells: 28.5%/542.63MB/00:03:48 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:04) INFO:    [Gog]:              Progress for Dead Cells: 28.8%/548.28MB/00:03:47 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:05) INFO:    [Gog]:              Progress for Dead Cells: 29.1%/553.93MB/00:03:46 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:06) INFO:    [Gog]:              Progress for Dead Cells: 29.4%/561.47MB/00:03:45 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:07) INFO:    [Gog]:              Progress for Dead Cells: 29.8%/567.12MB/00:03:44 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:08) INFO:    [Gog]:              Progress for Dead Cells: 30.1%/572.77MB/00:03:43 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:09) INFO:    [Gog]:              Progress for Dead Cells: 30.4%/578.43MB/00:03:42 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:10) INFO:    [Gog]:              Progress for Dead Cells: 30.7%/582.19MB/00:03:41 Down: 3.76MB/s / Disk: 3.76MB/s
(15:03:11) INFO:    [Gog]:              Progress for Dead Cells: 30.9%/589.73MB/00:03:41 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:12) INFO:    [Gog]:              Progress for Dead Cells: 31.3%/595.38MB/00:03:39 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:13) INFO:    [Gog]:              Progress for Dead Cells: 31.6%/601.04MB/00:03:38 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:14) INFO:    [Gog]:              Progress for Dead Cells: 31.9%/606.69MB/00:03:37 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:15) INFO:    [Gog]:              Progress for Dead Cells: 32.2%/614.22MB/00:03:37 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:16) INFO:    [Gog]:              Progress for Dead Cells: 32.6%/619.88MB/00:03:35 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:17) INFO:    [Gog]:              Progress for Dead Cells: 32.9%/625.53MB/00:03:34 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:18) INFO:    [Gog]:              Progress for Dead Cells: 33.2%/629.30MB/00:03:33 Down: 3.77MB/s / Disk: 3.77MB/s
(15:03:19) INFO:    [Gog]:              Progress for Dead Cells: 33.4%/636.83MB/00:03:33 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:20) INFO:    [Gog]:              Progress for Dead Cells: 33.8%/642.49MB/00:03:31 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:21) INFO:    [Gog]:              Progress for Dead Cells: 34.1%/648.14MB/00:03:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:22) INFO:    [Gog]:              Progress for Dead Cells: 34.4%/653.79MB/00:03:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:23) INFO:    [Gog]:              Progress for Dead Cells: 34.7%/659.44MB/00:03:29 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:24) INFO:    [Gog]:              Progress for Dead Cells: 35%/665.10MB/00:03:28 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:25) INFO:    [Gog]:              Progress for Dead Cells: 35.3%/670.75MB/00:03:27 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:26) INFO:    [Gog]:              Progress for Dead Cells: 35.6%/676.40MB/00:03:26 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:27) INFO:    [Gog]:              Progress for Dead Cells: 35.9%/683.94MB/00:03:25 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:28) INFO:    [Gog]:              Progress for Dead Cells: 36.3%/689.59MB/00:03:23 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:29) INFO:    [Gog]:              Progress for Dead Cells: 36.6%/695.24MB/00:03:22 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:30) INFO:    [Gog]:              Progress for Dead Cells: 36.9%/700.89MB/00:03:22 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:31) INFO:    [Gog]:              Progress for Dead Cells: 37.2%/706.55MB/00:03:21 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:32) INFO:    [Gog]:              Progress for Dead Cells: 37.5%/712.20MB/00:03:20 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:33) INFO:    [Gog]:              Progress for Dead Cells: 37.8%/717.85MB/00:03:19 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:34) INFO:    [Gog]:              Progress for Dead Cells: 38.1%/725.39MB/00:03:18 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:35) INFO:    [Gog]:              Progress for Dead Cells: 38.5%/731.04MB/00:03:16 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:36) INFO:    [Gog]:              Progress for Dead Cells: 38.8%/738.58MB/00:03:15 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:37) INFO:    [Gog]:              Progress for Dead Cells: 39.2%/746.11MB/00:03:14 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:38) INFO:    [Gog]:              Progress for Dead Cells: 39.6%/751.77MB/00:03:12 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:39) INFO:    [Gog]:              Progress for Dead Cells: 39.9%/759.30MB/00:03:11 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:40) INFO:    [Gog]:              Progress for Dead Cells: 40.3%/766.84MB/00:03:09 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:41) INFO:    [Gog]:              Progress for Dead Cells: 40.7%/774.38MB/00:03:08 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:42) INFO:    [Gog]:              Progress for Dead Cells: 41.1%/781.91MB/00:03:06 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:43) INFO:    [Gog]:              Progress for Dead Cells: 41.5%/789.45MB/00:03:04 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:44) INFO:    [Gog]:              Progress for Dead Cells: 41.9%/795.10MB/00:03:03 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:45) INFO:    [Gog]:              Progress for Dead Cells: 42.2%/802.64MB/00:03:02 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:46) INFO:    [Gog]:              Progress for Dead Cells: 42.6%/810.17MB/00:03:00 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:47) INFO:    [Gog]:              Progress for Dead Cells: 43%/815.83MB/00:02:59 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:48) INFO:    [Gog]:              Progress for Dead Cells: 43.3%/823.36MB/00:02:58 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:49) INFO:    [Gog]:              Progress for Dead Cells: 43.7%/829.02MB/00:02:56 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:50) INFO:    [Gog]:              Progress for Dead Cells: 44%/836.55MB/00:02:55 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:51) INFO:    [Gog]:              Progress for Dead Cells: 44.4%/842.20MB/00:02:54 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:52) INFO:    [Gog]:              Progress for Dead Cells: 44.7%/847.86MB/00:02:53 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:53) INFO:    [Gog]:              Progress for Dead Cells: 45%/853.51MB/00:02:52 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:54) INFO:    [Gog]:              Progress for Dead Cells: 45.3%/857.28MB/00:02:51 Down: 3.77MB/s / Disk: 3.77MB/s
(15:03:55) INFO:    [Gog]:              Progress for Dead Cells: 45.5%/862.93MB/00:02:51 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:56) INFO:    [Gog]:              Progress for Dead Cells: 45.8%/868.58MB/00:02:50 Down: 5.65MB/s / Disk: 5.65MB/s
(15:03:57) INFO:    [Gog]:              Progress for Dead Cells: 46.1%/872.35MB/00:02:49 Down: 3.76MB/s / Disk: 3.76MB/s
(15:03:58) INFO:    [Gog]:              Progress for Dead Cells: 46.3%/879.89MB/00:02:49 Down: 7.53MB/s / Disk: 7.53MB/s
(15:03:59) INFO:    [Gog]:              Progress for Dead Cells: 46.7%/885.54MB/00:02:47 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:00) INFO:    [Gog]:              Progress for Dead Cells: 47%/891.19MB/00:02:47 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:01) INFO:    [Gog]:              Progress for Dead Cells: 47.3%/896.84MB/00:02:46 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:02) INFO:    [Gog]:              Progress for Dead Cells: 47.6%/902.50MB/00:02:45 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:03) INFO:    [Gog]:              Progress for Dead Cells: 47.9%/908.15MB/00:02:44 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:04) INFO:    [Gog]:              Progress for Dead Cells: 48.2%/913.80MB/00:02:43 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:05) INFO:    [Gog]:              Progress for Dead Cells: 48.5%/919.45MB/00:02:42 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:06) INFO:    [Gog]:              Progress for Dead Cells: 48.8%/925.11MB/00:02:41 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:07) INFO:    [Gog]:              Progress for Dead Cells: 49.1%/930.76MB/00:02:40 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:08) INFO:    [Gog]:              Progress for Dead Cells: 49.4%/934.53MB/00:02:39 Down: 3.77MB/s / Disk: 3.77MB/s
(15:04:10) INFO:    [Gog]:              Progress for Dead Cells: 49.6%/940.18MB/00:02:39 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:10) INFO:    [Gog]:              Progress for Dead Cells: 49.9%/945.83MB/00:02:38 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:11) INFO:    [Gog]:              Progress for Dead Cells: 50.2%/951.48MB/00:02:37 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:12) INFO:    [Gog]:              Progress for Dead Cells: 50.5%/955.25MB/00:02:37 Down: 3.77MB/s / Disk: 3.77MB/s
(15:04:13) INFO:    [Gog]:              Progress for Dead Cells: 50.7%/960.90MB/00:02:36 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:14) INFO:    [Gog]:              Progress for Dead Cells: 51%/966.56MB/00:02:35 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:15) INFO:    [Gog]:              Progress for Dead Cells: 51.3%/972.21MB/00:02:34 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:16) INFO:    [Gog]:              Progress for Dead Cells: 51.6%/975.98MB/00:02:33 Down: 3.77MB/s / Disk: 3.77MB/s
(15:04:17) INFO:    [Gog]:              Progress for Dead Cells: 51.8%/981.63MB/00:02:33 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:18) INFO:    [Gog]:              Progress for Dead Cells: 52.1%/987.28MB/00:02:32 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:19) INFO:    [Gog]:              Progress for Dead Cells: 52.4%/992.93MB/00:02:31 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:20) INFO:    [Gog]:              Progress for Dead Cells: 52.7%/998.59MB/00:02:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:21) INFO:    [Gog]:              Progress for Dead Cells: 53%/1004.24MB/00:02:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:22) INFO:    [Gog]:              Progress for Dead Cells: 53.3%/1009.89MB/00:02:29 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:23) INFO:    [Gog]:              Progress for Dead Cells: 53.6%/1015.54MB/00:02:28 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:24) INFO:    [Gog]:              Progress for Dead Cells: 53.9%/1019.31MB/00:02:27 Down: 3.77MB/s / Disk: 3.77MB/s
(15:04:25) INFO:    [Gog]:              Progress for Dead Cells: 54.1%/1026.85MB/00:02:26 Down: 7.53MB/s / Disk: 7.53MB/s
(15:04:26) INFO:    [Gog]:              Progress for Dead Cells: 54.5%/1030.62MB/00:02:25 Down: 3.77MB/s / Disk: 3.77MB/s
(15:04:27) INFO:    [Gog]:              Progress for Dead Cells: 54.7%/1036.27MB/00:02:25 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:28) INFO:    [Gog]:              Progress for Dead Cells: 55%/1041.92MB/00:02:24 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:29) INFO:    [Gog]:              Progress for Dead Cells: 55.3%/1047.57MB/00:02:23 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:30) INFO:    [Gog]:              Progress for Dead Cells: 55.6%/1053.23MB/00:02:22 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:31) INFO:    [Gog]:              Progress for Dead Cells: 55.9%/1058.88MB/00:02:21 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:32) INFO:    [Gog]:              Progress for Dead Cells: 56.2%/1064.53MB/00:02:20 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:33) INFO:    [Gog]:              Progress for Dead Cells: 56.5%/1068.30MB/00:02:19 Down: 3.76MB/s / Disk: 3.76MB/s
(15:04:34) INFO:    [Gog]:              Progress for Dead Cells: 56.7%/1073.95MB/00:02:19 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:35) INFO:    [Gog]:              Progress for Dead Cells: 57%/1079.60MB/00:02:18 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:36) INFO:    [Gog]:              Progress for Dead Cells: 57.3%/1085.26MB/00:02:17 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:37) INFO:    [Gog]:              Progress for Dead Cells: 57.6%/1090.91MB/00:02:16 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:38) INFO:    [Gog]:              Progress for Dead Cells: 57.9%/1096.56MB/00:02:15 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:40) INFO:    [Gog]:              Progress for Dead Cells: 58.2%/1100.33MB/00:02:14 Down: 3.77MB/s / Disk: 3.77MB/s
(15:04:40) INFO:    [Gog]:              Progress for Dead Cells: 58.4%/1105.98MB/00:02:14 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:41) INFO:    [Gog]:              Progress for Dead Cells: 58.7%/1111.63MB/00:02:13 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:42) INFO:    [Gog]:              Progress for Dead Cells: 59%/1117.29MB/00:02:12 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:43) INFO:    [Gog]:              Progress for Dead Cells: 59.3%/1122.94MB/00:02:11 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:44) INFO:    [Gog]:              Progress for Dead Cells: 59.6%/1128.59MB/00:02:10 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:45) INFO:    [Gog]:              Progress for Dead Cells: 59.9%/1134.24MB/00:02:09 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:46) INFO:    [Gog]:              Progress for Dead Cells: 60.2%/1139.90MB/00:02:08 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:47) INFO:    [Gog]:              Progress for Dead Cells: 60.5%/1145.55MB/00:02:07 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:48) INFO:    [Gog]:              Progress for Dead Cells: 60.8%/1151.20MB/00:02:06 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:49) INFO:    [Gog]:              Progress for Dead Cells: 61.1%/1156.85MB/00:02:05 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:50) INFO:    [Gog]:              Progress for Dead Cells: 61.4%/1162.51MB/00:02:04 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:51) INFO:    [Gog]:              Progress for Dead Cells: 61.7%/1168.16MB/00:02:03 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:52) INFO:    [Gog]:              Progress for Dead Cells: 62%/1173.81MB/00:02:02 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:53) INFO:    [Gog]:              Progress for Dead Cells: 62.3%/1179.46MB/00:02:01 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:54) INFO:    [Gog]:              Progress for Dead Cells: 62.6%/1185.12MB/00:02:00 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:55) INFO:    [Gog]:              Progress for Dead Cells: 62.9%/1190.77MB/00:01:59 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:56) INFO:    [Gog]:              Progress for Dead Cells: 63.2%/1196.42MB/00:01:58 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:57) INFO:    [Gog]:              Progress for Dead Cells: 63.5%/1202.07MB/00:01:57 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:58) INFO:    [Gog]:              Progress for Dead Cells: 63.8%/1207.72MB/00:01:57 Down: 5.65MB/s / Disk: 5.65MB/s
(15:04:59) INFO:    [Gog]:              Progress for Dead Cells: 64.1%/1213.38MB/00:01:56 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:00) INFO:    [Gog]:              Progress for Dead Cells: 64.4%/1219.03MB/00:01:55 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:01) INFO:    [Gog]:              Progress for Dead Cells: 64.7%/1224.68MB/00:01:54 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:02) INFO:    [Gog]:              Progress for Dead Cells: 65%/1230.33MB/00:01:53 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:03) INFO:    [Gog]:              Progress for Dead Cells: 65.3%/1235.99MB/00:01:52 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:04) INFO:    [Gog]:              Progress for Dead Cells: 65.6%/1241.64MB/00:01:51 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:05) INFO:    [Gog]:              Progress for Dead Cells: 65.9%/1247.29MB/00:01:50 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:06) INFO:    [Gog]:              Progress for Dead Cells: 66.2%/1252.94MB/00:01:49 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:07) INFO:    [Gog]:              Progress for Dead Cells: 66.5%/1258.60MB/00:01:48 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:08) INFO:    [Gog]:              Progress for Dead Cells: 66.8%/1264.25MB/00:01:47 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:09) INFO:    [Gog]:              Progress for Dead Cells: 67.1%/1268.02MB/00:01:46 Down: 3.77MB/s / Disk: 3.77MB/s
(15:05:10) INFO:    [Gog]:              Progress for Dead Cells: 67.3%/1273.67MB/00:01:46 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:11) INFO:    [Gog]:              Progress for Dead Cells: 67.6%/1279.32MB/00:01:45 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:12) INFO:    [Gog]:              Progress for Dead Cells: 67.9%/1284.97MB/00:01:44 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:13) INFO:    [Gog]:              Progress for Dead Cells: 68.2%/1292.51MB/00:01:43 Down: 7.53MB/s / Disk: 7.53MB/s
(15:05:14) INFO:    [Gog]:              Progress for Dead Cells: 68.6%/1298.16MB/00:01:41 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:15) INFO:    [Gog]:              Progress for Dead Cells: 68.9%/1303.81MB/00:01:40 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:16) INFO:    [Gog]:              Progress for Dead Cells: 69.2%/1309.47MB/00:01:39 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:17) INFO:    [Gog]:              Progress for Dead Cells: 69.5%/1315.12MB/00:01:38 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:18) INFO:    [Gog]:              Progress for Dead Cells: 69.8%/1320.77MB/00:01:37 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:19) INFO:    [Gog]:              Progress for Dead Cells: 70.1%/1326.42MB/00:01:36 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:20) INFO:    [Gog]:              Progress for Dead Cells: 70.4%/1332.08MB/00:01:35 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:21) INFO:    [Gog]:              Progress for Dead Cells: 70.7%/1337.73MB/00:01:35 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:22) INFO:    [Gog]:              Progress for Dead Cells: 71%/1341.50MB/00:01:34 Down: 3.77MB/s / Disk: 3.77MB/s
(15:05:23) INFO:    [Gog]:              Progress for Dead Cells: 71.2%/1347.15MB/00:01:33 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:24) INFO:    [Gog]:              Progress for Dead Cells: 71.5%/1352.80MB/00:01:32 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:25) INFO:    [Gog]:              Progress for Dead Cells: 71.8%/1358.45MB/00:01:31 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:26) INFO:    [Gog]:              Progress for Dead Cells: 72.1%/1364.11MB/00:01:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:27) INFO:    [Gog]:              Progress for Dead Cells: 72.4%/1369.76MB/00:01:29 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:28) INFO:    [Gog]:              Progress for Dead Cells: 72.7%/1375.41MB/00:01:28 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:29) INFO:    [Gog]:              Progress for Dead Cells: 73%/1381.06MB/00:01:27 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:30) INFO:    [Gog]:              Progress for Dead Cells: 73.3%/1384.83MB/00:01:26 Down: 3.76MB/s / Disk: 3.76MB/s
(15:05:31) INFO:    [Gog]:              Progress for Dead Cells: 73.5%/1390.48MB/00:01:26 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:32) INFO:    [Gog]:              Progress for Dead Cells: 73.8%/1396.14MB/00:01:25 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:33) INFO:    [Gog]:              Progress for Dead Cells: 74.1%/1401.79MB/00:01:24 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:34) INFO:    [Gog]:              Progress for Dead Cells: 74.4%/1407.44MB/00:01:23 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:35) INFO:    [Gog]:              Progress for Dead Cells: 74.7%/1411.21MB/00:01:22 Down: 3.77MB/s / Disk: 3.77MB/s
(15:05:36) INFO:    [Gog]:              Progress for Dead Cells: 74.9%/1416.86MB/00:01:21 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:37) INFO:    [Gog]:              Progress for Dead Cells: 75.2%/1422.51MB/00:01:20 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:38) INFO:    [Gog]:              Progress for Dead Cells: 75.5%/1428.17MB/00:01:19 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:39) INFO:    [Gog]:              Progress for Dead Cells: 75.8%/1433.82MB/00:01:18 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:40) INFO:    [Gog]:              Progress for Dead Cells: 76.1%/1437.59MB/00:01:17 Down: 3.77MB/s / Disk: 3.77MB/s
(15:05:41) INFO:    [Gog]:              Progress for Dead Cells: 76.3%/1443.24MB/00:01:17 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:42) INFO:    [Gog]:              Progress for Dead Cells: 76.6%/1448.89MB/00:01:16 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:43) INFO:    [Gog]:              Progress for Dead Cells: 76.9%/1454.55MB/00:01:15 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:44) INFO:    [Gog]:              Progress for Dead Cells: 77.2%/1460.20MB/00:01:14 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:45) INFO:    [Gog]:              Progress for Dead Cells: 77.5%/1465.85MB/00:01:13 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:46) INFO:    [Gog]:              Progress for Dead Cells: 77.8%/1471.50MB/00:01:12 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:47) INFO:    [Gog]:              Progress for Dead Cells: 78.1%/1477.15MB/00:01:11 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:48) INFO:    [Gog]:              Progress for Dead Cells: 78.4%/1482.81MB/00:01:10 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:49) INFO:    [Gog]:              Progress for Dead Cells: 78.7%/1488.46MB/00:01:09 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:50) INFO:    [Gog]:              Progress for Dead Cells: 79%/1494.11MB/00:01:08 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:51) INFO:    [Gog]:              Progress for Dead Cells: 79.3%/1497.88MB/00:01:07 Down: 3.76MB/s / Disk: 3.76MB/s
(15:05:52) INFO:    [Gog]:              Progress for Dead Cells: 79.5%/1503.53MB/00:01:07 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:53) INFO:    [Gog]:              Progress for Dead Cells: 79.8%/1509.18MB/00:01:06 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:54) INFO:    [Gog]:              Progress for Dead Cells: 80.1%/1514.84MB/00:01:05 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:55) INFO:    [Gog]:              Progress for Dead Cells: 80.4%/1520.49MB/00:01:04 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:56) INFO:    [Gog]:              Progress for Dead Cells: 80.7%/1526.14MB/00:01:03 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:57) INFO:    [Gog]:              Progress for Dead Cells: 81%/1531.79MB/00:01:02 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:58) INFO:    [Gog]:              Progress for Dead Cells: 81.3%/1537.45MB/00:01:01 Down: 5.65MB/s / Disk: 5.65MB/s
(15:05:59) INFO:    [Gog]:              Progress for Dead Cells: 81.6%/1543.10MB/00:01:00 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:00) INFO:    [Gog]:              Progress for Dead Cells: 81.9%/1546.87MB/00:00:59 Down: 3.76MB/s / Disk: 3.76MB/s
(15:06:01) INFO:    [Gog]:              Progress for Dead Cells: 82.1%/1552.52MB/00:00:58 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:02) INFO:    [Gog]:              Progress for Dead Cells: 82.4%/1558.17MB/00:00:57 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:03) INFO:    [Gog]:              Progress for Dead Cells: 82.7%/1563.82MB/00:00:56 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:04) INFO:    [Gog]:              Progress for Dead Cells: 83%/1569.48MB/00:00:55 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:05) INFO:    [Gog]:              Progress for Dead Cells: 83.3%/1575.13MB/00:00:54 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:06) INFO:    [Gog]:              Progress for Dead Cells: 83.6%/1580.78MB/00:00:53 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:07) INFO:    [Gog]:              Progress for Dead Cells: 83.9%/1586.43MB/00:00:52 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:08) INFO:    [Gog]:              Progress for Dead Cells: 84.2%/1592.09MB/00:00:51 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:09) INFO:    [Gog]:              Progress for Dead Cells: 84.5%/1595.85MB/00:00:50 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:10) INFO:    [Gog]:              Progress for Dead Cells: 84.7%/1601.51MB/00:00:50 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:11) INFO:    [Gog]:              Progress for Dead Cells: 85%/1607.16MB/00:00:49 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:12) INFO:    [Gog]:              Progress for Dead Cells: 85.3%/1612.81MB/00:00:48 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:13) INFO:    [Gog]:              Progress for Dead Cells: 85.6%/1618.46MB/00:00:47 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:14) INFO:    [Gog]:              Progress for Dead Cells: 85.9%/1624.12MB/00:00:46 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:15) INFO:    [Gog]:              Progress for Dead Cells: 86.2%/1629.77MB/00:00:45 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:16) INFO:    [Gog]:              Progress for Dead Cells: 86.5%/1635.42MB/00:00:44 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:18) INFO:    [Gog]:              Progress for Dead Cells: 86.8%/1641.07MB/00:00:43 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:19) INFO:    [Gog]:              Progress for Dead Cells: 87.1%/1646.73MB/00:00:42 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:20) INFO:    [Gog]:              Progress for Dead Cells: 87.4%/1652.38MB/00:00:41 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:21) INFO:    [Gog]:              Progress for Dead Cells: 87.7%/1656.15MB/00:00:40 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:22) INFO:    [Gog]:              Progress for Dead Cells: 87.9%/1661.80MB/00:00:39 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:23) INFO:    [Gog]:              Progress for Dead Cells: 88.2%/1667.45MB/00:00:38 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:24) INFO:    [Gog]:              Progress for Dead Cells: 88.5%/1673.10MB/00:00:37 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:25) INFO:    [Gog]:              Progress for Dead Cells: 88.8%/1678.76MB/00:00:36 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:26) INFO:    [Gog]:              Progress for Dead Cells: 89.1%/1684.41MB/00:00:35 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:27) INFO:    [Gog]:              Progress for Dead Cells: 89.4%/1690.06MB/00:00:34 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:28) INFO:    [Gog]:              Progress for Dead Cells: 89.7%/1695.71MB/00:00:33 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:29) INFO:    [Gog]:              Progress for Dead Cells: 90%/1699.48MB/00:00:32 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:30) INFO:    [Gog]:              Progress for Dead Cells: 90.2%/1705.13MB/00:00:32 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:31) INFO:    [Gog]:              Progress for Dead Cells: 90.5%/1710.79MB/00:00:31 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:32) INFO:    [Gog]:              Progress for Dead Cells: 90.8%/1716.44MB/00:00:30 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:33) INFO:    [Gog]:              Progress for Dead Cells: 91.1%/1722.09MB/00:00:29 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:34) INFO:    [Gog]:              Progress for Dead Cells: 91.4%/1727.74MB/00:00:28 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:35) INFO:    [Gog]:              Progress for Dead Cells: 91.7%/1731.51MB/00:00:27 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:36) INFO:    [Gog]:              Progress for Dead Cells: 91.9%/1737.16MB/00:00:26 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:37) INFO:    [Gog]:              Progress for Dead Cells: 92.2%/1742.82MB/00:00:25 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:38) INFO:    [Gog]:              Progress for Dead Cells: 92.5%/1748.47MB/00:00:24 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:39) INFO:    [Gog]:              Progress for Dead Cells: 92.8%/1754.12MB/00:00:23 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:40) INFO:    [Gog]:              Progress for Dead Cells: 93.1%/1759.77MB/00:00:22 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:41) INFO:    [Gog]:              Progress for Dead Cells: 93.4%/1765.43MB/00:00:21 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:42) INFO:    [Gog]:              Progress for Dead Cells: 93.7%/1771.08MB/00:00:20 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:43) INFO:    [Gog]:              Progress for Dead Cells: 94%/1774.85MB/00:00:19 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:44) INFO:    [Gog]:              Progress for Dead Cells: 94.2%/1780.50MB/00:00:19 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:45) INFO:    [Gog]:              Progress for Dead Cells: 94.5%/1786.15MB/00:00:18 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:46) INFO:    [Gog]:              Progress for Dead Cells: 94.8%/1789.92MB/00:00:17 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:47) INFO:    [Gog]:              Progress for Dead Cells: 95%/1795.57MB/00:00:16 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:48) INFO:    [Gog]:              Progress for Dead Cells: 95.3%/1801.22MB/00:00:15 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:49) INFO:    [Gog]:              Progress for Dead Cells: 95.6%/1804.99MB/00:00:14 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:50) INFO:    [Gog]:              Progress for Dead Cells: 95.8%/1810.64MB/00:00:13 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:51) INFO:    [Gog]:              Progress for Dead Cells: 96.1%/1816.30MB/00:00:12 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:52) INFO:    [Gog]:              Progress for Dead Cells: 96.4%/1821.95MB/00:00:11 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:53) INFO:    [Gog]:              Progress for Dead Cells: 96.7%/1827.60MB/00:00:10 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:54) INFO:    [Gog]:              Progress for Dead Cells: 97%/1833.25MB/00:00:09 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:55) INFO:    [Gog]:              Progress for Dead Cells: 97.3%/1837.02MB/00:00:08 Down: 3.77MB/s / Disk: 3.77MB/s
(15:06:56) INFO:    [Gog]:              Progress for Dead Cells: 97.5%/1842.67MB/00:00:08 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:57) INFO:    [Gog]:              Progress for Dead Cells: 97.8%/1848.33MB/00:00:07 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:58) INFO:    [Gog]:              Progress for Dead Cells: 98.1%/1853.98MB/00:00:06 Down: 5.65MB/s / Disk: 5.65MB/s
(15:06:59) INFO:    [Gog]:              Progress for Dead Cells: 98.4%/1859.63MB/00:00:05 Down: 5.65MB/s / Disk: 5.65MB/s
(15:07:00) INFO:    [Gog]:              Progress for Dead Cells: 98.7%/1865.28MB/00:00:04 Down: 5.65MB/s / Disk: 5.65MB/s
(15:07:01) INFO:    [Gog]:              Progress for Dead Cells: 99%/1870.94MB/00:00:03 Down: 5.65MB/s / Disk: 5.65MB/s
(15:07:02) INFO:    [Gog]:              Progress for Dead Cells: 99.3%/1876.59MB/00:00:02 Down: 5.65MB/s / Disk: 5.65MB/s
(15:07:03) INFO:    [Gog]:              Progress for Dead Cells: 99.6%/1882.24MB/00:00:01 Down: 5.65MB/s / Disk: 5.65MB/s
(15:07:08) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:09) INFO:    [Backend]:          Adding shortcuts for Dead Cells
(15:07:09) INFO:    [DownloadManager]:  Finished Installation of 1237807960
(15:07:09) INFO:    [DownloadManager]:  1237807960 added to download manager finished.
(15:07:09) INFO:    [DownloadManager]:  1237807960 removed from download manager.
(15:07:09) INFO:    [Frontend]:         Refreshing gog Library
(15:07:09) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:07:09) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:09) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:09) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:09) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:09) INFO:    [Gog]:              Getting GOG library
(15:07:09) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:07:21) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:21) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:21) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:21) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:26) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:26) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:26) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:26) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:32) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:32) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:32) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:32) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:37) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:37) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:37) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:37) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:53) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:53) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:53) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:53) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:53) INFO:    [Gog]:              Saved games data
(15:07:53) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:53) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:53) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:56) INFO:    [Backend]:          Launching Dead Cells (1237807960)
(15:07:56) INFO:    [Backend]:          Preventing display from sleep
(15:07:56) INFO:    [Backend]:          Stopping Display Power Saver Blocker
(15:07:56) INFO:    [Backend]:          Preventing machine to sleep
(15:07:56) INFO:    [Backend]:          Stopping Power Saver Blocker
(15:07:56) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:56) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:56) INFO:    [Frontend]:         Refreshing gog Library
(15:07:56) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:07:56) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:56) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:56) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:07:56) INFO:    [Gog]:              Getting GOG library
(15:07:56) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:08:20) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:20) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:20) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:20) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:25) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:25) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:25) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:25) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:30) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:30) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:30) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:30) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:41) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:41) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:41) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:41) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:47) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:47) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:47) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:47) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:52) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:52) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:52) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:52) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:52) INFO:    [Gog]:              Saved games data
(15:08:52) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:52) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:08:52) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:41) INFO:    [Backend]:          Launching Dead Cells (1237807960)
(15:21:41) INFO:    [Backend]:          Stopping Power Saver Blocker
(15:21:41) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:41) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:41) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:41) INFO:    [Gog]:              Launching Dead Cells: HEROIC_APP_NAME=1237807960 HEROIC_APP_RUNNER=gog HEROIC_APP_SOURCE=gog LD_PRELOAD= /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json launch "/home/jp3/Games/Dead Cells" 1237807960 --platform linux
(15:21:42) INFO:    [Backend]:          Stopping Display Power Saver Blocker
(15:21:42) INFO:    [Frontend]:         Refreshing gog Library
(15:21:42) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:21:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:42) INFO:    [Gog]:              Getting GOG library
(15:21:42) INFO:    [Gog]:              Running command: /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json auth
(15:21:42) INFO:    [Backend]:          Launching Dead Cells (1237807960)
(15:21:42) INFO:    [Backend]:          Stopping Power Saver Blocker
(15:21:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:42) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:43) INFO:    [Gog]:              Launching Dead Cells: HEROIC_APP_NAME=1237807960 HEROIC_APP_RUNNER=gog HEROIC_APP_SOURCE=gog LD_PRELOAD= /nix/store/sby67qpypmi5b5gy16symyv59rcqjmp2-heroic-unwrapped-2.9.1/share/heroic/build/bin/linux/gogdl --auth-config-path /home/jp3/.config/heroic/gog_store/auth.json launch "/home/jp3/Games/Dead Cells" 1237807960 --platform linux
(15:21:43) INFO:    [Backend]:          Stopping Display Power Saver Blocker
(15:21:43) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:43) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:44) INFO:    [Backend]:          Launching Dead Cells (1237807960)
(15:21:44) INFO:    [Backend]:          Stopping Power Saver Blocker
(15:21:44) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:44) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:44) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:48) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:48) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:48) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:48) INFO:    [Gog]:              Got install info from cache for 1237807960 on windows platform
(15:21:50) ERROR:   [Backend]:          Aborting not possible. Could not find a matching abort controller for 1237807960
(15:21:50) INFO:    [Backend]:          Trying to kill 1237807960
(15:21:51) INFO:    [Backend]:          Killed 1237807960
```
