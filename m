From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: assembly mode fails to open because PySide2 can't be found
Date: Fri, 27 Jun 2025 07:09:17 +0000
Message-ID: <420391.c3011946555@nixpkgs.nixlore.dev>
In-Reply-To: <420391@nixpkgs.nixlore.dev>
References: <420391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420391#issuecomment-3011946555
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same exact freecad package as you used in your nixpkgs version:
```
on  HEAD (4206c4c) [$] in bash took 3s
nixpkgs ❯ nom build -f . freecad --print-out-paths
Finished at 09:07:43 after 2s
/nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1

on  HEAD (4206c4c) [$] in bash took 2s
nixpkgs ❯ realwhich freecad
/nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/bin/FreeCAD

on  HEAD (4206c4c) [$] in bash
nixpkgs ❯
```
see git revision and nix store hash
