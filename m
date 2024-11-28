From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmark3: 4.18994 -> 4.19552
Date: Thu, 28 Nov 2024 21:16:40 +0000
Message-ID: <358172.r2468819496@nixpkgs.nixlore.dev>
In-Reply-To: <358172@nixpkgs.nixlore.dev>
References: <358172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358172#pullrequestreview-2468819496
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds and starts fine

```
$ proxmark3
library loaded
executable path: /nix/store/6h1h1829i6blnpm6gq6jk1naj4b96lrz-proxmark3-4.19552/bin/.proxmark3-wrapped
  dirname: /nix/store/6h1h1829i6blnpm6gq6jk1naj4b96lrz-proxmark3-4.19552/bin
  basename: .proxmark3-wrapped
module path: /nix/store/hfk3gp5z5xwxrsh27pjnx624djlnl3hb-whereami-unstable-2022-02-18/lib/libwhereami.so
  dirname: /nix/store/hfk3gp5z5xwxrsh27pjnx624djlnl3hb-whereami-unstable-2022-02-18/lib
  basename: libwhereami.so
[=] Session log /home/nyanotech/.proxmark3/logs/log_20241128211529.txt
[+] loaded `/home/nyanotech/.proxmark3/preferences.json`
[=] OFFLINE mode. Check "proxmark3 -h" if it's not what you want.



  8888888b.  888b     d888  .d8888b.   
  888   Y88b 8888b   d8888 d88P  Y88b  
  888    888 88888b.d88888      .d88P  
  888   d88P 888Y88888P888     8888"  
  8888888P"  888 Y888P 888      "Y8b.  
  888        888  Y8P  888 888    888  
  888        888   "   888 Y88b  d88P 
  888        888       888  "Y8888P"    [ ☕ ]

Release v4.19552 - Orca

  [ Join us: finance creative freedom! ]
     Patreon - https://www.patreon.com/iceman1001/


  [ Proxmark3 RFID instrument ]


[offline] pm3 --> 
```

Reviewed-by: nyanotech <nyanotech@users.noreply.github.com>
