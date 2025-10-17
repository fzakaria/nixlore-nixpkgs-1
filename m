From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Fri, 17 Oct 2025 22:21:40 +0000
Message-ID: <345899.c3417409895@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-3417409895
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I think this has broken my setup where I'm setting `nixpkgs = someOldNixpkgs` in a nixos container, as now it cannot evaluate without:

```
       >
       >        error: The option `containers.craterMatthew.boot.isNspawnContainer' does not exist. Definition values:
       >        - In `/nix/store/i5b37k1kib0yfdks2nzqgzksfpbihvp9-source/nixos/modules/virtualisation/nixos-containers.nix': true
```
