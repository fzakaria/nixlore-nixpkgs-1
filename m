From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lha: unstable-2021-01-07 -> unstable-2024-11-27
Date: Thu, 09 Jan 2025 02:17:53 +0000
Message-ID: <372014.rc1908076664@nixpkgs.nixlore.dev>
In-Reply-To: <372014.patch.fd1cc0746a81@nixpkgs.nixlore.dev>
References: <372014@nixpkgs.nixlore.dev> <372014.patch.fd1cc0746a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372014#discussion_r1908076664
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lh/lha/package.nix b/pkgs/by-name/lh/lha/package.nix
> @@ -7,27 +7,30 @@
> [...]
> -    maintainers = [ maintainers.sander ];
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [
> +      sander
> +      momeemt
> +    ];
>      # Some of the original LhA code has been rewritten and the current author
>      # considers adopting a "true" free and open source license for it.

nit: the difference in LHa from `meta.description` vs LhA in this comment. Mostly just to be consistent with whatever is more correct.
