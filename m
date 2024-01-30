From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.umap-learn: fix umap-learn
Date: Tue, 30 Jan 2024 18:06:15 +0000
Message-ID: <284824.rc1471720271@nixpkgs.nixlore.dev>
In-Reply-To: <284824.patch.2979c1c47c38@nixpkgs.nixlore.dev>
References: <284824@nixpkgs.nixlore.dev> <284824.patch.2979c1c47c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284824#discussion_r1471720271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
> @@ -37,10 +46,44 @@ buildPythonPackage rec {
> [...]
> +      matplotlib
> +      pandas
> +      scikit-image
> +      seaborn
> +      tbb
> +      tensorflow
> +      tensorflow-probability
> +    ];

all is probably a combination of the others. Please re-use things.
