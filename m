From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pcodec: init at 0.4.2
Date: Tue, 25 Mar 2025 17:13:51 +0000
Message-ID: <392913.rc2012570546@nixpkgs.nixlore.dev>
In-Reply-To: <392913.rc2012562584@nixpkgs.nixlore.dev>
References: <392913@nixpkgs.nixlore.dev> <392913.rc2012562584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392913#discussion_r2012570546
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcodec/default.nix b/pkgs/development/python-modules/pcodec/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pytestCheckHook,
> +
> +  numpy,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pcodec";
> +  version = "0.4.2";

done
