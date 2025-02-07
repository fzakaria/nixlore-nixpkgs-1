From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microcodeAmd-platomav: init at 0-unstable-2025-04-13
Date: Fri, 07 Feb 2025 10:58:59 +0000
Message-ID: <336331.rc1946351751@nixpkgs.nixlore.dev>
In-Reply-To: <336331.rc1943021541@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev> <336331.rc1943021541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331#discussion_r1946351751
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcode-amd-platomav/package.nix b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  # The decimal number of the CPU family can be optained with
> +  # `cat /proc/cpuinfo | grep family`
> +  # See also https://en.wikipedia.org/wiki/List_of_AMD_CPU_microarchitectures#Nomenclature
> +  withFamily15h ? true, # Decimal 21
> +  withFamily16h ? true, # Decimal 22
> +  withFamily17h ? true, # Decimal 23
> +  withFamily19h ? true, # Decimal 25
> +  withFamily1Ah ? true, # Decimal 26

I thought of this as a way to make the packaging more modular, not really needed per se.
Given that the final size is really small we could just package everything tho.
