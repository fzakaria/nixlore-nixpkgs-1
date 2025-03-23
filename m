From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] froide-govplan: init at 0-unstable-2025-01-27
Date: Sun, 23 Mar 2025 15:28:05 +0000
Message-ID: <349750.rc2009145744@nixpkgs.nixlore.dev>
In-Reply-To: <349750.patch.14153b31a8f1@nixpkgs.nixlore.dev>
References: <349750@nixpkgs.nixlore.dev> <349750.patch.14153b31a8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349750#discussion_r2009145744
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/froide-govplan/package.nix b/pkgs/by-name/fr/froide-govplan/package.nix
> @@ -0,0 +1,127 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  makeWrapper,

Let's use makeBinaryWrapper
