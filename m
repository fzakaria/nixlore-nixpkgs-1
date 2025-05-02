From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Fri, 02 May 2025 08:58:20 +0000
Message-ID: <295211.rc2071314492@nixpkgs.nixlore.dev>
In-Reply-To: <295211.patch.f85d6515fe25@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev> <295211.patch.f85d6515fe25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#discussion_r2071314492
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -637,4 +637,138 @@ rec {
> [...]
> +        children
> +        : The children of the node, represented as a list of nodes
> +
> +      */
> +      node = name: type: arguments: properties: children: { inherit name type arguments properties children; };
> +
> +      /**
> +        Helper function for generting the format of a typed value as expected by pkgs.formats.kdl

typo: generating
