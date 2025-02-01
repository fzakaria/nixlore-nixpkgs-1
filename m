From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 5.3.1 -> 5.3.2
Date: Sat, 01 Feb 2025 20:13:48 +0000
Message-ID: <378553.rc1938337984@nixpkgs.nixlore.dev>
In-Reply-To: <378553.patch.a9c69c0691f2@nixpkgs.nixlore.dev>
References: <378553@nixpkgs.nixlore.dev> <378553.patch.a9c69c0691f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378553#discussion_r1938337984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owncloud-client/package.nix b/pkgs/by-name/ow/owncloud-client/package.nix
> @@ -2,29 +2,33 @@
> [...]
> +  qt6Packages,
> +  # nativeBuildInputs
>    pkg-config,
>    cmake,
>    extra-cmake-modules,
> -  qt6,
> -  qt6Packages,
> +  # buildInputs

We don't really need those comments.
