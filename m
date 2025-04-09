From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Wed, 09 Apr 2025 08:45:30 +0000
Message-ID: <391562.rc2034812881@nixpkgs.nixlore.dev>
In-Reply-To: <391562.patch.44ecf227fca0@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev> <391562.patch.44ecf227fca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#discussion_r2034812881
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -105,6 +105,7 @@ stdenv.mkDerivation rec {
>        ))
>        (lib.withFeature ncursesSupport "ncursesw")
>        (lib.withFeature systemdSupport "systemd")
> +      (lib.withFeatureAs systemdSupport "sysusersdir" "${placeholder "bin"}/lib/sysusers.d")

Is bin the right output for this?
