From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Thu, 25 Sep 2025 13:27:15 +0000
Message-ID: <384975.rc2379093204@nixpkgs.nixlore.dev>
In-Reply-To: <384975.rc2379077327@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.rc2379077327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2379093204
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  buildInputs =
> +    [
> +      libuuid
> +      libX11
> +      fftw
> +      fftwFloat
> +      hwloc

There are also some R scripts in `$out/bin`, but they do not have shebang lines at the start
