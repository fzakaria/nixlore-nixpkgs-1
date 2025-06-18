From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Wed, 18 Jun 2025 13:14:02 +0000
Message-ID: <417589.rc2154574789@nixpkgs.nixlore.dev>
In-Reply-To: <417589.rc2154531798@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev> <417589.rc2154531798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#discussion_r2154574789
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus-cxx/package.nix b/pkgs/by-name/db/dbus-cxx/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  cmake,
> +  ninja,
> +  pkg-config,
> +  libsigcxx30,
> +}:
> +stdenv.mkDerivation {
> +  name = "dbus-cxx";

Okay. Haven't seen this pattern before, is the newest commit what you mean?
