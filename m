From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvb-apps: init at 1.1.1-unstable-2014-03-21
Date: Wed, 08 Nov 2023 18:14:45 +0000
Message-ID: <266108.rc1387027287@nixpkgs.nixlore.dev>
In-Reply-To: <266108.rc1385319225@nixpkgs.nixlore.dev>
References: <266108@nixpkgs.nixlore.dev> <266108.rc1385319225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266108#discussion_r1387027287
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvb-apps/default.nix b/pkgs/applications/video/dvb-apps/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, stdenv
> +, fetchurl
> +, perl
> +, fetchpatch
> +,
> +}:
> +stdenv.mkDerivation {
> +  name = "dvb-apps-3d43b280298c";

Ah. Then the version should be `1.1.1-unstable-2014-03-21` according to [package naming conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).
