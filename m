From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odc-loader: init at 0.5.1
Date: Sat, 05 Apr 2025 10:24:21 +0000
Message-ID: <396276.rc2029833775@nixpkgs.nixlore.dev>
In-Reply-To: <396276.rc2029831712@nixpkgs.nixlore.dev>
References: <396276@nixpkgs.nixlore.dev> <396276.rc2029831712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396276#discussion_r2029833775
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odc-loader/default.nix b/pkgs/development/python-modules/odc-loader/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    geopandas
> +    pytestCheckHook
> +  ] ++ optional-dependencies.all;
> +
> +  disabledTests = [
> +    # urllib url open error

Thanks @GaetanLepage !

I have updated it.
