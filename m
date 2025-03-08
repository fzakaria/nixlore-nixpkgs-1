From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sat, 08 Mar 2025 22:47:15 +0000
Message-ID: <313013.r2669274474@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#pullrequestreview-2669274474
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for linking the guide in `requireFile`. it still forces a lot of burden onto the user, but it's better than being left to flail in the dark. i'll remove my PR block.

package output structure could be improved though.
```
ls -F ./result/bin
assets/  gamecontrollerdb.txt@	Zelda64Recompiled*
```
best to link only the executables into `bin/` and keep the assets somewhere in `share/` or even `opt/`.
