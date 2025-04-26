From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Sat, 26 Apr 2025 15:55:13 +0000
Message-ID: <331873.c2832347846@nixpkgs.nixlore.dev>
In-Reply-To: <331873@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#issuecomment-2832347846
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heavy_check_mark: 
```
nix-build -A nixosTests.boot.uefiCdrom -A nixosTests.boot.biosUsb
nix-build -A nixosTests.boot.biosNetboot
```
