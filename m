From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sun, 06 Jul 2025 13:42:32 +0000
Message-ID: <401753.rc2188297413@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108919839@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108919839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2188297413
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

What do you mean by unfair? The lines of code he refers to are no longer in the code. How am I supposed to answer this question?
