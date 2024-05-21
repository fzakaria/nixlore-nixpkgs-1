From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sfepy: 2023.1 -> 2024.1
Date: Tue, 21 May 2024 09:05:13 +0000
Message-ID: <313314.rc1607933204@nixpkgs.nixlore.dev>
In-Reply-To: <313314.rc1607923981@nixpkgs.nixlore.dev>
References: <313314@nixpkgs.nixlore.dev> <313314.rc1607923981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313314#discussion_r1607933204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -15,23 +21,34 @@
> [...]
> +    oldest-supported-numpy
> +    setuptools
> +    scikit-build
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  dependencies = [

It still builds fine.
