From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Sun, 25 May 2025 19:58:03 +0000
Message-ID: <409968.rc2106293284@nixpkgs.nixlore.dev>
In-Reply-To: <409968.patch.e3b9409e56af@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev> <409968.patch.e3b9409e56af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#discussion_r2106293284
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plink/default.nix b/pkgs/development/python-modules/plink/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "${version}_as_released";
> +    sha256 = "sha256-+WUyQvQY9Fx47GikzJ4gcCpSIjvk5756FP0bDdF6Ack=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [ sphinx ];

`sphinx` only gets use to build docs;
What happens when you do `pythonRemoveDeps = [ "sphinx" ];`
