From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dukpy: init at 0.4.0
Date: Sun, 14 Jul 2024 02:40:49 +0000
Message-ID: <326984.rc1676999838@nixpkgs.nixlore.dev>
In-Reply-To: <326984.patch.bc2251120c00@nixpkgs.nixlore.dev>
References: <326984@nixpkgs.nixlore.dev> <326984.patch.bc2251120c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326984#discussion_r1676999838
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [ mutf8 ];
> +
> +  pythonImportsCheck = [ "dukpy" ];
> +
> +  meta = {
> +    description = "Simple JavaScript interpreter for Python";
> +    homepage = "https://github.com/amol-/dukpy";

```suggestion
    homepage = "https://github.com/amol-/dukpy";
    changelog = "https://github.com/amol-/dukpy/releases/tag/${version}";
```
Adding `meta.changelog` is useful for future updates.
