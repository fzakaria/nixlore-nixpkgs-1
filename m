From: "TheMaxMur" <TheMaxMur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spectacle not working
Date: Tue, 16 Apr 2024 09:07:10 +0000
Message-ID: <302002.c2058606036@nixpkgs.nixlore.dev>
In-Reply-To: <302002@nixpkgs.nixlore.dev>
References: <302002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302002#issuecomment-2058606036
X-GitHub-Login: TheMaxMur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to have been fixed

```bash
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/yy5l09gfsagkv8rswblknmsjc2gyr20d-source`
```
