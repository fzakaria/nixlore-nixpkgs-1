From: "snpschaaf" <snpschaaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-markdownextradata-plugin: init at 0.2.4
Date: Mon, 18 Dec 2023 12:02:55 +0000
Message-ID: <271193.rc1430050039@nixpkgs.nixlore.dev>
In-Reply-To: <271193.rc1429803704@nixpkgs.nixlore.dev>
References: <271193@nixpkgs.nixlore.dev> <271193.rc1429803704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271193#discussion_r1430050039
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix b/pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, pythonOlder
> +, pyyaml
> +, click
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mkdocs-markdownextradata-plugin";
> +  version = "0.2.4";

Your right! 

Going to use the packaged [`mkdocs-macros`](https://github.com/fralau/mkdocs_macros_plugin) plugin.
