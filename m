From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 06:48:21 +0000
Message-ID: <365681.rc1887983893@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.c0f482463366@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.c0f482463366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887983893
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cobble/default.nix b/pkgs/development/python-modules/cobble/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "python-cobble";
> +    rev = version;
> +    hash = "sha256-xi6cCSUnMYc5Tp6+TQlC9Oo9kpam5C7QGCul/IoTW1k=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

You don't need to have `wheel` here (not obvious I know).
