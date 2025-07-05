From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 05 Jul 2025 14:13:24 +0000
Message-ID: <401753.rc2187312201@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108919839@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108919839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2187312201
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  # Configure CMake flags based on Python support
> +  cmakeFlags =
> +    [
> +      "-DSKIP_SWIG=${if enablePython then "OFF" else "ON"}"
> +    ]
> +    ++ lib.optionals enablePython [
> +      "-DPYTHON_EXECUTABLE=${python3Packages.python}/bin/python"
> +      "-DPython3_EXECUTABLE=${python3Packages.python}/bin/python"

Since there is obviously no longer any interest in solving the problem and the package build works fine as it is, I consider the matter closed.
