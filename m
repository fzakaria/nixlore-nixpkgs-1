From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime-legacy1: init at 24.35.30872.32
Date: Sat, 28 Dec 2024 18:25:42 +0000
Message-ID: <368848.rc1898962151@nixpkgs.nixlore.dev>
In-Reply-To: <368848.patch.264fe7518c75@nixpkgs.nixlore.dev>
References: <368848@nixpkgs.nixlore.dev> <368848.patch.264fe7518c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368848#discussion_r1898962151
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    description = "Intel Graphics Compute Runtime for OpenCL with support for Gen8, Gen9 and Gen11 GPUs.d";
> +    mainProgram = "ocloc";
> +    homepage = "https://github.com/intel/compute-runtime";
> +    changelog = "https://github.com/intel/compute-runtime/releases/tag/${version}";
> +    license = licenses.mit;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"

If this only supports Intel CPUs, what's the point of aarch64-linux support?
