From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.mcfgthreads_pre_gcc_13: drop
Date: Thu, 25 Apr 2024 05:14:40 +0000
Message-ID: <305387.rc1578854882@nixpkgs.nixlore.dev>
In-Reply-To: <305387.rc1578785916@nixpkgs.nixlore.dev>
References: <305387@nixpkgs.nixlore.dev> <305387.rc1578785916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305387#discussion_r1578854882
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
> @@ -31,8 +31,8 @@ stdenvNoCC.mkDerivation (finalAttrs:
>          --subst-var-by bash ${bash} \
>          --subst-var-by dxvk32 ${dxvk32} \
>          --subst-var-by dxvk64 ${dxvk64} \
> -        --subst-var-by mcfgthreads32 "${pkgsCross.mingw32.windows.mcfgthreads_pre_gcc_13}" \
> -        --subst-var-by mcfgthreads64 "${pkgsCross.mingwW64.windows.mcfgthreads_pre_gcc_13}"
> +        --subst-var-by mcfgthreads32 "${pkgsCross.mingw32.windows.mcfgthreads}" \
> +        --subst-var-by mcfgthreads64 "${pkgsCross.mingwW64.windows.mcfgthreads}"

I just pushed the fix tonight to the 2.3.1 update PR.
