From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chime: init at 0.7-unstable-2023-03-06
Date: Mon, 23 Dec 2024 02:40:52 +0000
Message-ID: <367491.rc1895175949@nixpkgs.nixlore.dev>
In-Reply-To: <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
References: <367491@nixpkgs.nixlore.dev> <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367491#discussion_r1895175949
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chime/default.nix b/pkgs/development/python-modules/chime/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  poetry-core,
> +  stdenv,
> +}:
> +
> +buildPythonPackage {
> +  pname = "chime";
> +  version = "unstable-2023-03-06";

I am not sure if the version is exactly what it should be. I'd suggest you start packaging one version before the last, do all the stuff then use that `maintainers/scripts/update.nix` to update it to the latest version, that would define the right version.
