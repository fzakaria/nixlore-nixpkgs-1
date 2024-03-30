From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 22:56:50 +0000
Message-ID: <298388.rc1545507973@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.e30bae6a69fc@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.e30bae6a69fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545507973
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -100,6 +100,16 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>      })
> +    (fetchpatch {
> +      name = "Improve-hipamd-compat-check.patch";
> +      url = "https://github.com/GZGavinZhao/clr/commit/f52172a0767f88bf386dc615a3354156d023bdb8.patch";
> +      hash = "sha256-kbEeJsQgAxbNfBCPB2Jny4z526UAnIxHNQLGsD2iFvg=";
> +    })
> +    (fetchpatch {
> +      name = "improve-rocclr-isa-compatibility-check.patch";

This commit says it is is written by Cordell Bloor and signed-off by you.

Where is this from?
Are we allowed to include this?
