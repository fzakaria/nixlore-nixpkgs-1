From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwhois: unbreak darwin
Date: Fri, 08 Nov 2024 19:42:11 +0000
Message-ID: <354573.rc1834983017@nixpkgs.nixlore.dev>
In-Reply-To: <354573.patch.ce43435b2720@nixpkgs.nixlore.dev>
References: <354573@nixpkgs.nixlore.dev> <354573.patch.ce43435b2720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354573#discussion_r1834983017
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/jwhois/default.nix b/pkgs/tools/networking/jwhois/default.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # TODO: this should probably be fixed at a lower level than this?
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-undef-prefix";

Is this still necessary?
