From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Wed, 09 Jul 2025 00:24:58 +0000
Message-ID: <421560.rc2193663843@nixpkgs.nixlore.dev>
In-Reply-To: <421560.rc2193442450@nixpkgs.nixlore.dev>
References: <421560@nixpkgs.nixlore.dev> <421560.rc2193442450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421560#discussion_r2193663843
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "rectangle-packer"
> +    "lxml"
> +  ];
> +
> +  pythonRemoveDeps = [ "pyqt6-qt6" ];
> +
> +  pythonImportsCheck = [ "beeref" ];
> +

Oh yes sure (in this case, no need to explicitly have `doCheck = true`, you can get rid of it).
