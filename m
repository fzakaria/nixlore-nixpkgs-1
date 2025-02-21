From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.color-manager: init at 0-unstable-2024-11-15
Date: Fri, 21 Feb 2025 20:49:24 +0000
Message-ID: <368041.rc1966152342@nixpkgs.nixlore.dev>
In-Reply-To: <368041.rc1965380226@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev> <368041.rc1965380226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041#discussion_r1966152342
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basic-colormath/default.nix b/pkgs/development/python-modules/basic-colormath/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [ pillow ];
> +

I thought so, but I guess we weren't. However, we should be now.
