From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 09:45:58 +0000
Message-ID: <400430.rc2052200388@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052161166@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052161166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052200388
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  dejagnu,
> +
> +  nix-update-script,
> +  nixosTests,
> +  callPackage,
> +}:
> +let
> +  build_src =

I know, for me it just seems like an overkill to create separate derivation just for patched src, but if you think it's cleaner this way then ok
