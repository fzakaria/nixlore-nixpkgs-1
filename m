From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:33:58 +0000
Message-ID: <396618.rc2030262618@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030262618
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/skeeto/u-config/releases/download/v0.33.3/u-config-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-wtSGgU99/UJ06Ww5+tmorhBx70It+cvfp2EO8fCH9ew=";
> +  };
> +
> +  pkgM4 = fetchurl {
> +    url = "https://gitlab.freedesktop.org/pkg-config/pkg-config/-/raw/eb866ade77d933c3237a5c9e2114ca65c3baa537/pkg.m4.in";

Is there a reason behind the choice of the commit `eb866ade77d933c3237a5c9e2114ca65c3baa537`?
