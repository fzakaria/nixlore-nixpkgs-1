From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx-lv2-theme: init at 1.4.2
Date: Wed, 30 Oct 2024 14:39:26 +0000
Message-ID: <351220.rc1822778800@nixpkgs.nixlore.dev>
In-Reply-To: <351220.patch.34fe58c3a134@nixpkgs.nixlore.dev>
References: <351220@nixpkgs.nixlore.dev> <351220.patch.34fe58c3a134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351220#discussion_r1822778800
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-lv2-theme/default.nix b/pkgs/development/python-modules/sphinx-lv2-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    pname = "sphinx_lv2_theme";
> +    inherit version;
> +    hash = "sha256-Sgma4gxCcXnAzwgfAdU2alVHeEgNicLXegM0Z+BufDg=";
> +  };
> +

```suggestion
  src = fetchFromGitLab {
    owner = "LV2";
    repo = "sphinx_lv2_theme";
    rev = "v${version}";
    hash = "";
  };

```
