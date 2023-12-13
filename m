From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime4k: init at 4.0.1
Date: Wed, 13 Dec 2023 21:33:04 +0000
Message-ID: <273830.rc1425907457@nixpkgs.nixlore.dev>
In-Reply-To: <273830.rc1425164971@nixpkgs.nixlore.dev>
References: <273830@nixpkgs.nixlore.dev> <273830.rc1425164971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273830#discussion_r1425907457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anime4k/package.nix b/pkgs/by-name/an/anime4k/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, runCommandLocal
> +, fetchFromGitHub
> +}:
> +
> +runCommandLocal "anime4k"

If we are just copying files from A to B we might as well just use fetchFromGitHub
