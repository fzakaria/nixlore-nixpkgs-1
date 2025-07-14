From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Mon, 14 Jul 2025 21:51:44 +0000
Message-ID: <401564.rc2205891447@nixpkgs.nixlore.dev>
In-Reply-To: <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r2205891447
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,58 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

small nit: nowadays prefered pattern is finalAttrs instead of rec
