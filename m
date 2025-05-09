From: "grosheth" <grosheth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Fri, 09 May 2025 13:17:07 +0000
Message-ID: <404903.c2866503144@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#issuecomment-2866503144
X-GitHub-Login: grosheth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried multiple time to nix fmt and it either formats it weird like this:
```
{ lib
, fetchFromGitHub
, buildGoModule
,
}:
...
```
or exactly like I have now when in one line.

I don't think the first result is actually correct, what i am doing wrong with nix fmt? @NixOS/nix-formatting

I ran this
```
nix fmt ../work/nixpkgs/pkgs/by-name/gy/gysmo/package.nix

../work/nixpkgs/pkgs/by-name/gy/gysmo/package.nix
1 / 1 have been reformatted
```
