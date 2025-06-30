From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Mon, 30 Jun 2025 03:30:47 +0000
Message-ID: <421159.rc2174142162@nixpkgs.nixlore.dev>
In-Reply-To: <421159.rc2174139953@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.rc2174139953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2174142162
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  fmt,
> +  catch2,
> +  cxxopts,
> +
> +  gnumake,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

protonmail-export relies on libraries built outside of Go, so I used both. This PR isn't done though.
