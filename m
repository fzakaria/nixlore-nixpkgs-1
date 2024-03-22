From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] payme: fix version number string
Date: Fri, 22 Mar 2024 01:11:54 +0000
Message-ID: <297480.rc1534916735@nixpkgs.nixlore.dev>
In-Reply-To: <297480.patch.39b733e65229@nixpkgs.nixlore.dev>
References: <297480@nixpkgs.nixlore.dev> <297480.patch.39b733e65229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297480#discussion_r1534916735
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
> @@ -8,11 +8,27 @@ buildGoModule rec {
>      owner = "jovandeginste";
>      repo = "payme";
>      rev = "v${version}";
> -    hash = "sha256-WE/sAs0VSeb5UKkUy1iyjyXtgDmlQhdZkw8HMMSbQiE=";
> +    hash = "sha256-2gZgmYgLaJQRQ+3VOUDnMm5QBjfKyxyutVf9NrbGO3g=";

This is somewhat dangerous, since it modified the hash.

However, given that I can't provide a better solution right now, I will not pursue this.
