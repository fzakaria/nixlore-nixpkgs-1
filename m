From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Tue, 02 Apr 2024 14:37:23 +0000
Message-ID: <299579.rc1548021313@nixpkgs.nixlore.dev>
In-Reply-To: <299579.rc1545473200@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev> <299579.rc1545473200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1548021313
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +, exempi
> +, cargo
> +, rustPlatform
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "papers";
> +  version = "unstable-2024-3-27";

Why 45 rather than 46 ?
