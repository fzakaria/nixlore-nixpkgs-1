From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dclock: init at 0.1.0
Date: Tue, 03 Dec 2024 22:45:49 +0000
Message-ID: <361576.rc1868460651@nixpkgs.nixlore.dev>
In-Reply-To: <361576@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576#discussion_r1868460651
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dclock/default.nix b/pkgs/applications/misc/dclock/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, haskellPackages }:

Kindly use [nixfmt](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=nixfmt) to format your package
