From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Sun, 09 Mar 2025 03:50:03 +0000
Message-ID: <385040.rc1986210690@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1986210690
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
> @@ -58,30 +58,24 @@ php.buildComposerProject2 (finalAttrs: {
> [...]
> -          gd
> -          imagick
> -          mbstring
> -          pdo
> -          simplexml
> -        ])
> -        ++ lib.optionals withPostgreSQL (
> -          with all;

Nixfmt made this absurdly tall (as usual), so removing `with` to try to help readability.
