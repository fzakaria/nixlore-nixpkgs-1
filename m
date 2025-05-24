From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_OWNERS:_add_more_standard_environment=E2=80=93r?= =?utf-8?q?elated_libraries?=
Date: Sat, 24 May 2025 10:13:37 +0000
Message-ID: <410455.rc2105778723@nixpkgs.nixlore.dev>
In-Reply-To: <410455.patch.1015c45b0e60@nixpkgs.nixlore.dev>
References: <410455@nixpkgs.nixlore.dev> <410455.patch.1015c45b0e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410455#discussion_r2105778723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -28,13 +28,19 @@
> [...]
>  /lib/fileset                @infinisil @hsjobeki
> +## Standard environment–related libraries
> +/lib/customisation.nix      @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/derivations.nix        @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/fetchers.nix           @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/meta.nix               @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/source-types.nix       @alyssais @Ericson2314 @NixOS/stdenv
> +/lib/systems                @alyssais @Ericson2314 @NixOS/stdenv

Note that with the way the codeowners file / workflow currently works, this will cause infinisil and hsjobeki to **not** be pinged for any of the newly added files anymore, even though they are listed for `/lib` in general.

I approach this problem in #373527 a while back, but that hasn't received any feedback, yet.

(nit: Ericson2314 is part of NixOS/stdenv, AFAICT, so might not need to be listed explicitly)
