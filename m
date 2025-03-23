From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dive: 0.12.0 -> 0.13.0
Date: Sun, 23 Mar 2025 18:56:39 +0000
Message-ID: <391981.rc2009199102@nixpkgs.nixlore.dev>
In-Reply-To: <391981.rc2008953093@nixpkgs.nixlore.dev>
References: <391981@nixpkgs.nixlore.dev> <391981.rc2008953093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391981#discussion_r2009199102
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dive/package.nix b/pkgs/by-name/di/dive/package.nix
> @@ -31,26 +30,6 @@ buildGoModule rec {
>      lvm2
>    ];
>  
> -  patches = [
> -    # fix scrolling
> -    # See https://github.com/wagoodman/dive/pull/447
> -    (fetchpatch {

Oh right, I should have noticed that! Amended in 9141f46cc970
