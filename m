From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subs2cia: init at 0.5
Date: Wed, 09 Jul 2025 07:52:36 +0000
Message-ID: <420520.rc2194325468@nixpkgs.nixlore.dev>
In-Reply-To: <420520.patch.29cfe79d5604@nixpkgs.nixlore.dev>
References: <420520@nixpkgs.nixlore.dev> <420520.patch.29cfe79d5604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420520#discussion_r2194325468
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subs2cia/package.nix b/pkgs/by-name/su/subs2cia/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "subs2cia ";

nice catch, thanks
