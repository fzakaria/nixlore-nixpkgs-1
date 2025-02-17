From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-flex_3: inits at version 3.2.11
Date: Mon, 17 Feb 2025 12:21:46 +0000
Message-ID: <381176.c2662960502@nixpkgs.nixlore.dev>
In-Reply-To: <381176@nixpkgs.nixlore.dev>
References: <381176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381176#issuecomment-2662960502
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem to be the case:
```
nix-shell maintainers/scripts/update.nix --argstr path re-flex_3
Going to be running update for following packages:

Press Enter key to continue...

Running update for:

Packages updated!
```
After adding nix-update-script:
```
nix-shell maintainers/scripts/update.nix --argstr path re-flex_3
Going to be running update for following packages:
 - reflex-3.2.11

Press Enter key to continue...

Running update for:
 - reflex-3.2.11: UPDATING ...
 - reflex-3.2.11: DONE.

Packages updated!
```
The overlays does not change the packages:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/by-name-overlay.nix
