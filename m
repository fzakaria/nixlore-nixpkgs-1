From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Fri, 10 May 2024 20:22:39 +0000
Message-ID: <303416.rc1597197418@nixpkgs.nixlore.dev>
In-Reply-To: <303416.patch.36d4305d4079@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev> <303416.patch.36d4305d4079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#discussion_r1597197418
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -69,6 +69,10 @@ python3.pkgs.buildPythonApplication rec {
>      # Fix cross-compilation of proc-macro (and mesa)
>      # https://github.com/mesonbuild/meson/issues/12973
>      ./0001-Revert-rust-recursively-pull-proc-macro-dependencies.patch
> +
> +    # Fix compilation of Meson using Ninja 1.12

Why vendoring this patch?
