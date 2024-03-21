From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.5.0 -> 1.7.1
Date: Thu, 21 Mar 2024 11:05:39 +0000
Message-ID: <291177.rc1533670658@nixpkgs.nixlore.dev>
In-Reply-To: <291177.rc1533605584@nixpkgs.nixlore.dev>
References: <291177@nixpkgs.nixlore.dev> <291177.rc1533605584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291177#discussion_r1533670658
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/opentoonz/default.nix b/pkgs/applications/graphics/opentoonz/default.nix
> @@ -1,8 +1,38 @@
> [...]
> +, lib
> +, stdenv
> +, superlu
> +, wrapQtAppsHook
> +, callPackage
> +}:
> +let
> +  source = import ./source.nix { inherit fetchFromGitHub; };

Theyn does not look active. That fork was not touched for years:

https://github.com/NixOS/nixpkgs/issues/290642
