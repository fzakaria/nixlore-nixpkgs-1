From: "palfrey" <palfrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyroaring: init at 1.0.0
Date: Mon, 31 Mar 2025 19:09:42 +0000
Message-ID: <394749.rc2021625594@nixpkgs.nixlore.dev>
In-Reply-To: <394749.rc2020357832@nixpkgs.nixlore.dev>
References: <394749@nixpkgs.nixlore.dev> <394749.rc2020357832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394749#discussion_r2021625594
X-GitHub-Login: palfrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +with python3.pkgs;

Fixed
