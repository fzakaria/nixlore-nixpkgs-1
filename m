From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rotki: init at 1.31.2
Date: Fri, 19 Jan 2024 17:47:45 +0000
Message-ID: <281781.c1900837795@nixpkgs.nixlore.dev>
In-Reply-To: <281781@nixpkgs.nixlore.dev>
References: <281781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281781#issuecomment-1900837795
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
cannot execute /nix/store/2pwssllbbyjrkcgqq92x7kmswlzs5dyz-rotki-1.31.2/bin/rotki: You are trying to run an unpatched binary on nixos, but you have not configured NIX_LD or NIX_LD_x86_64-linux. See https://github.com/Mic92/nix-ld for more details
```
Current issue

I ran:
```sh
nix run github:adamjedrzejewski/nixpkgs/add-rotki#rotki
```
