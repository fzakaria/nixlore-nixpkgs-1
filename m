From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 14 May 2025 09:06:10 +0000
Message-ID: <401753.rc2088452398@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2088452398
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ruby
> +    swig
> +  ];
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [
> +    python3Packages.pybind11

I doubt you meant to add this to `nativeCheckInputs`. I cannot tell if you are interested in the Python bindings or not.
