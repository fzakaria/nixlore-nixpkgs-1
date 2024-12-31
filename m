From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.8.4 -> 2.9.0
Date: Tue, 31 Dec 2024 20:01:34 +0000
Message-ID: <369744.rc1900252068@nixpkgs.nixlore.dev>
In-Reply-To: <369744.patch.7c52e7a08b9c@nixpkgs.nixlore.dev>
References: <369744@nixpkgs.nixlore.dev> <369744.patch.7c52e7a08b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369744#discussion_r1900252068
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -1,20 +1,21 @@
> [...]
>  }:
>  let
> -  version = "2.8.4";
> +  version = "2.9.0";
>    dist = fetchFromGitHub {
>      owner = "caddyserver";
>      repo = "dist";
>      rev = "v${version}";

Use tag
