From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32cubemx: wrap with FHSEnv
Date: Sat, 13 Jan 2024 23:13:06 +0000
Message-ID: <280833.rc1451619341@nixpkgs.nixlore.dev>
In-Reply-To: <280833.patch.2769038b99d9@nixpkgs.nixlore.dev>
References: <280833@nixpkgs.nixlore.dev> <280833.patch.2769038b99d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280833#discussion_r1451619341
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
> @@ -1,84 +1,115 @@
> [...]
> +        partial Linux® Device Tree for Arm® Cortex®-A core), through a
> +        step-by-step process.
> +      '';
> +      homepage = "https://www.st.com/en/development-tools/stm32cubemx.html";
> +      sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +      license = licenses.unfree;
> +      maintainers = with maintainers; [ angaz wucke13 ];
> +      platforms = platforms.all;

I believe it is a bit misleading, since Java does not run in all platforms.
But I don't think it will be a serious problem.
