From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Wed, 13 Dec 2023 13:11:27 +0000
Message-ID: <271885.rc1425335162@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425157478@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425157478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1425335162
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,226 @@
> +{ lib, stdenvNoCC, fetchFromGitHub, buildNpmPackage, buildGoModule, runCommand, openapi-generator-cli, nodePackages, poetry, python3, codespell, makeWrapper }:

done
