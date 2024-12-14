From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 14 Dec 2024 10:03:31 +0000
Message-ID: <365111.rc1885007863@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.d7bb9fc630c3@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.d7bb9fc630c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1885007863
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  pythonImportsCheck = [ "inflate64" ];
> +

Tests?
