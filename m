From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aranym: init at 1.1.0
Date: Mon, 15 Apr 2024 14:18:07 +0000
Message-ID: <300370.rc1565877383@nixpkgs.nixlore.dev>
In-Reply-To: <300370.rc1545788759@nixpkgs.nixlore.dev>
References: <300370@nixpkgs.nixlore.dev> <300370.rc1545788759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300370#discussion_r1565877383
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +, autoreconfHook
> +, fetchFromGitHub
> +, libGLU
> +, pkg-config
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation (finalAttrs:{

Typo :)
