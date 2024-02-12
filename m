From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Mon, 12 Feb 2024 16:02:03 +0000
Message-ID: <287629.c1938989132@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1938989132
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MinerSebas now it should work in your case.

Still doesn't work :shrug: 
```
nix run github:D3vil0p3r/nixpkgs/patch-8#unix-privesc-check -- standard
Assuming the OS is: linux
/nix/store/g7pq0y4hxj4bsmpfq3yz5r8n925z6rzc-which-2.21/bin/which: no file in (/run/wrappers/bin:/home/sebastian/.nix-profile/bin:/nix/profile/bin:/home/sebastian/.local/state/nix/profile/bin:/etc/profiles/per-user/sebastian/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin:/sbin:/usr/sbin)
ERROR: Dependend program 'file' is mising.  Can't run.  Sorry!
```
