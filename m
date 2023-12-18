From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-markdownextradata-plugin: init at 0.2.4
Date: Mon, 18 Dec 2023 09:43:30 +0000
Message-ID: <271193.rc1429803704@nixpkgs.nixlore.dev>
In-Reply-To: <271193.patch.e94296f5d628@nixpkgs.nixlore.dev>
References: <271193@nixpkgs.nixlore.dev> <271193.patch.e94296f5d628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271193#discussion_r1429803704
X-GitHub-Login: nikstur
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

This tools seems abandoned as it hasn't received any updates for 2 years. Are you sure we should include this in Nixpkgs?
