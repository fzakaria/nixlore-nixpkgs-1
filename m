From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Sun, 25 May 2025 11:55:25 +0000
Message-ID: <408602.rc2106178077@nixpkgs.nixlore.dev>
In-Reply-To: <408602.patch.e3caaae858fb@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev> <408602.patch.e3caaae858fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#discussion_r2106178077
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -2,9 +2,12 @@
> [...]
>    stdenv,
>    fetchFromGitHub,
> +  fetchpatch,
>    rustPlatform,
>    just,
>    libcosmicAppHook,
> +  jq,
> +  gnused,

Isn't sed in stdenv?
