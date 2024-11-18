From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colour-science: init at 0.4.6
Date: Mon, 18 Nov 2024 17:51:06 +0000
Message-ID: <280956.rc1847018366@nixpkgs.nixlore.dev>
In-Reply-To: <280956.patch.f57220bf396b@nixpkgs.nixlore.dev>
References: <280956@nixpkgs.nixlore.dev> <280956.patch.f57220bf396b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280956#discussion_r1847018366
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colour-science/default.nix b/pkgs/development/python-modules/colour-science/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    "test_machado2009"
> +    "test_photometry"
> +  ];
> +
> +  pythonImportsCheck = [ "colour" ];
> +
> +  meta = {
> +    description = "Colour Science for Python";

```suggestion
    description = "Algorithms and datasets for colour science";
```
