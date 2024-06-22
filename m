From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papers: 45.0-unstable-2024-03-27 -> 46.2
Date: Sat, 22 Jun 2024 09:53:34 +0000
Message-ID: <320100.rc1649621475@nixpkgs.nixlore.dev>
In-Reply-To: <320100.patch.56fba1e91daa@nixpkgs.nixlore.dev>
References: <320100@nixpkgs.nixlore.dev> <320100.patch.56fba1e91daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320100#discussion_r1649621475
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -37,16 +37,16 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "papers";
> -  version = "45.0-unstable-2024-03-27";
> +  version = "46.1";

46.2 was released (only metadata changes): https://gitlab.gnome.org/GNOME/Incubator/papers/-/compare/46.1...46.2
