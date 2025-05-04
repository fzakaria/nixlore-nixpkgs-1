From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Sun, 04 May 2025 12:12:54 +0000
Message-ID: <295211.rc2072601466@nixpkgs.nixlore.dev>
In-Reply-To: <295211.patch.f85d6515fe25@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev> <295211.patch.f85d6515fe25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#discussion_r2072601466
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -637,4 +637,138 @@ rec {
> [...]
> +      };
> +      valueType = listOf node;
> +    in
> +    valueType);
> +
> +    lib = {
> +      /**
> +        Helper function for generating attrsets expect by pkgs.formats.kdl

typo: expected
