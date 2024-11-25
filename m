From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 25 Nov 2024 15:10:43 +0000
Message-ID: <357608.rc1856786600@nixpkgs.nixlore.dev>
In-Reply-To: <357608.r2458715870@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.r2458715870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1856786600
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix b/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix
> @@ -0,0 +1,79 @@
> [...]
> +    owner = "ipbus";
> +    repo = "ipbus-software";
> +    hash = "sha256-R+a9VmONyWh3BEYoMjRcXKv+3HaNcKbJDnYH1hXHdPg=";
> +    rev = "refs/tags/v${version}";
> +  };
> +
> +  patches = [
> +    ./8e2cd0c597ecc199438d3144aa119f6fcdd8990d.patch

Patches in Nixpkgs are usually named with something descriptive (e.g. `avoid-bin-bash.patch`)
