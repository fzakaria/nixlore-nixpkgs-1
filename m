From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freesweep: 1.0.2 -> 1.0.2-unstable-2024-04-19
Date: Sat, 25 Jan 2025 15:02:22 +0000
Message-ID: <373800.rc1929559129@nixpkgs.nixlore.dev>
In-Reply-To: <373800.patch.d43db7865db3@nixpkgs.nixlore.dev>
References: <373800@nixpkgs.nixlore.dev> <373800.patch.d43db7865db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373800#discussion_r1929559129
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freesweep/package.nix b/pkgs/by-name/fr/freesweep/package.nix
> @@ -3,31 +3,41 @@
> [...]
> +    rev = "68c0ee5b29d1087d216d95875a7036713cd25fc0";
> +    hash = "sha256-ZnAH7mIuBMFLdrtJOY8PzNbxv+GDEFAgyEtWCpTH2Us=";
>    };
>  
> +  patches = [
> +    ./0001-include-strings.h.patch
> +    ./0002-fix-Wformat-security.patch
> +    ./0003-remove-ac_func_malloc.patch

Add a short description why each patch is necessary, and _if possible_, link to an upstream tracking issue or commit
