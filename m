From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 29 Apr 2026 15:07:02 +0000
Message-ID: <401753.rc3162036868@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc3109970473@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc3109970473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3162036868
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  ++ lib.optionals withPython [
> +    python3Packages.python
> +    python3Packages.pybind11
> +  ];
> +
> +  cmakeFlags = [
> +    # Pass the derivation path. Nix's CMAKE_PREFIX_PATH setup should handle the rest.
> +    "-DCMAKE_PREFIX_PATH=${gz-cmake}"

i've removed it
