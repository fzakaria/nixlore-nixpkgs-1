From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.color-manager: init at 0-unstable-2024-11-15
Date: Fri, 21 Feb 2025 12:11:38 +0000
Message-ID: <368041.rc1965380799@nixpkgs.nixlore.dev>
In-Reply-To: <368041.patch.17101ad0914d@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev> <368041.patch.17101ad0914d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041#discussion_r1965380799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-manager/default.nix b/pkgs/development/python-modules/color-manager/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    tqdm
> +    basic-colormath
> +  ];
> +

```suggestion

  doCheck = false;

```
I don't think we can test https://github.com/ShayHill/basic_colormath/tree/main/tests
