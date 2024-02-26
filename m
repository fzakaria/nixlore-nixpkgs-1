From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Mon, 26 Feb 2024 02:26:07 +0000
Message-ID: <287805.c1963210083@nixpkgs.nixlore.dev>
In-Reply-To: <287805@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#issuecomment-1963210083
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 287805` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages failed to build:
> * swayfx
> * swayfx-unwrapped
> 
> 8 packages built:

swayfx still need wlroots_0_16, it shouldn't inherit sway's buildInput if it cannot be guaranteed to be released synchronously with sway

https://github.com/NixOS/nixpkgs/blob/cff84a2086451a31a552a672da95f132bd7c10af/pkgs/by-name/sw/swayfx-unwrapped/package.nix#L14
