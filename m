From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.132.1 -> 0.133.1
Date: Fri, 20 Sep 2024 09:10:55 +0000
Message-ID: <337551.rc1768263277@nixpkgs.nixlore.dev>
In-Reply-To: <337551.rc1768246070@nixpkgs.nixlore.dev>
References: <337551@nixpkgs.nixlore.dev> <337551.rc1768246070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337551#discussion_r1768263277
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -1,25 +1,25 @@
>  { stdenv
>  , lib
> -, buildGoModule
> +, buildGo123Module

Got it, thank you. Now the version of the `go` package is already at `1.22.6` and above, so we can use `buildGoModule` again.
