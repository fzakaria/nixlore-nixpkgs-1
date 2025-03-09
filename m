From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sun, 09 Mar 2025 00:40:51 +0000
Message-ID: <313013.c2708589413@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-2708589413
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for linking the guide in `requireFile`. it still forces a lot of burden onto the user, but it's better than being left to flail in the dark. i'll remove my PR block.
> 
> package output structure could be improved though.
> 
> ```
> ls -F ./result/bin
> assets/  gamecontrollerdb.txt@	Zelda64Recompiled*
> ```
> 
> best to link only the executables into `bin/` and keep the assets somewhere in `share/` or even `opt/`.

`Zelda64Recompiled` requires those two to be read in its working directory to load, but I moved assets to $out/share and symlinked.
