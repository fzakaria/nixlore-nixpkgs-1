From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Sat, 10 Feb 2024 14:04:56 +0000
Message-ID: <287629.c1937015656@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1937015656
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is missing depenencies:
```
$ nix run github:D3vil0p3r/nixpkgs/patch-8#unix-privesc-check -- standard
Assuming the OS is: linux
which: no file in (/run/wrappers/bin:/home/sebastian/.nix-profile/bin:/nix/profile/bin:/home/sebastian/.local/state/nix/profile/bin:/etc/profiles/per-user/sebastian/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin:/sbin:/usr/sbin)
ERROR: Dependend program 'file' is mising.  Can't run.  Sorry!
```
Once i enter a nix-shell that contains toybox, the script succesfully runs.
