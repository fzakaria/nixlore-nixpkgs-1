From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apted: init at 1.0.3
Date: Sun, 29 Dec 2024 16:17:59 +0000
Message-ID: <277506.rc1899158383@nixpkgs.nixlore.dev>
In-Reply-To: <277506.rc1899142636@nixpkgs.nixlore.dev>
References: <277506@nixpkgs.nixlore.dev> <277506.rc1899142636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277506#discussion_r1899158383
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apted/default.nix b/pkgs/development/python-modules/apted/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchFromGitHub,
> +  unittestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "apted";
> +  version = "1.0.3";
> +  format = "setuptools";

Done!  Cc: @FliegendeWurst
