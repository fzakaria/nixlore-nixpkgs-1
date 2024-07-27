From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylacrosse: drop nose dependency
Date: Sat, 27 Jul 2024 20:23:40 +0000
Message-ID: <330500.rc1694013436@nixpkgs.nixlore.dev>
In-Reply-To: <330500.patch.82845a483d15@nixpkgs.nixlore.dev>
References: <330500@nixpkgs.nixlore.dev> <330500.patch.82845a483d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330500#discussion_r1694013436
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylacrosse/default.nix b/pkgs/development/python-modules/pylacrosse/default.nix
> @@ -23,18 +23,22 @@ buildPythonPackage rec {
>      hash = "sha256-jrkehoPLYbutDfxMBO/vlx4nMylTNs/gtvoBTFHFsDw=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/hthiery/python-lacrosse/commit/cc2623c667bc252360a9b5ccb4fc05296cf23d9c.patch?full_index=1";

Could you link the PR here so we can track its progress?
