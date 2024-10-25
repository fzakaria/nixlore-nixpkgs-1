From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch3d: init at 0.7.8
Date: Fri, 25 Oct 2024 16:44:38 +0000
Message-ID: <351186.rc1817031723@nixpkgs.nixlore.dev>
In-Reply-To: <351186.rc1816906451@nixpkgs.nixlore.dev>
References: <351186@nixpkgs.nixlore.dev> <351186.rc1816906451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351186#discussion_r1817031723
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch3d/default.nix b/pkgs/development/python-modules/pytorch3d/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "V${version}";
> +    hash = "sha256-DEEWWfjwjuXGc0WQInDTmtnWSIDUifyByxdg7hpdHlo=";
> +  };
> +
> +  nativeBuildInputs = lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
> +  build-system = [
> +    setuptools
> +    wheel

H'm. It came from nix-init, it's probably declared in the toml?
