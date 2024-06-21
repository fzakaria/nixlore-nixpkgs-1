From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 18:42:31 +0000
Message-ID: <321405.c2183275573@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#issuecomment-2183275573
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see us in the check-format logs, but I guess that's because the security policy enforces using the workflow file from master?

Logs
```
Checking paths: pkgs/os-specific/bsd
Checking paths: pkgs/build-support/php
Checking paths: pkgs/development/cuda-modules pkgs/test/cuda pkgs/top-level/cuda-packages.nix 
Checking paths: nixos/modules/services/cluster/k3s nixos/tests/k3s pkgs/applications/networking/cluster/k3s 
Checking paths: maintainers/maintainer-list.nix maintainers/team-list.nix 
Checking paths: pkgs/applications/video/mpv/scripts
Checking paths: pkgs/development/php-packages
Checking paths: pkgs/applications/editors/vscode/extensions
```
https://github.com/NixOS/nixpkgs/actions/runs/9618191097/job/26531550883?pr=321405
