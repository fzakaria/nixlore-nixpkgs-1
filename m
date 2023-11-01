From: "BruceBoterf" <BruceBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq, search index error
Date: Wed, 01 Nov 2023 21:08:55 +0000
Message-ID: <264885.c1789688786@nixpkgs.nixlore.dev>
In-Reply-To: <264885@nixpkgs.nixlore.dev>
References: <264885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264885#issuecomment-1789688786
X-GitHub-Login: BruceBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @IogaMaster 

I am seeing this on my nix os as well:

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.20231013.898cb20`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
 
 ```
