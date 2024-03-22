From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] payme: fix version number string
Date: Fri, 22 Mar 2024 12:55:28 +0000
Message-ID: <297480.rc1535529337@nixpkgs.nixlore.dev>
In-Reply-To: <297480.rc1534916735@nixpkgs.nixlore.dev>
References: <297480@nixpkgs.nixlore.dev> <297480.rc1534916735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297480#discussion_r1535529337
X-GitHub-Login: SuperSandro2000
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

The easiest solution would be to just fill that has with zeros and don't worry about it but if you want to go the complicated route, sure.
