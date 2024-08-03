From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nifty8: init at 8.5.2
Date: Sat, 03 Aug 2024 00:50:15 +0000
Message-ID: <331151.rc1702421902@nixpkgs.nixlore.dev>
In-Reply-To: <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
References: <331151@nixpkgs.nixlore.dev> <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331151#discussion_r1702421902
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  pythonImportsCheck = [ "nifty8" ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.mpcdf.mpg.de/ift/nifty";
> +    description = "Bayesian Imaging library for high-dimensional posteriors";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ parras ];
> +  };

- #208242
```suggestion
  meta = {
    homepage = "https://gitlab.mpcdf.mpg.de/ift/nifty";
    description = "Bayesian Imaging library for high-dimensional posteriors";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ parras ];
  };
```
