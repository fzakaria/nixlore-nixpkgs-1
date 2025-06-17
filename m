From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Tue, 17 Jun 2025 18:30:39 +0000
Message-ID: <417589.rc2152914640@nixpkgs.nixlore.dev>
In-Reply-To: <417589.patch.89f56d4b736a@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev> <417589.patch.89f56d4b736a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#discussion_r2152914640
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus-cxx/package.nix b/pkgs/by-name/db/dbus-cxx/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +  cmake,
> +  ninja,
> +  pkg-config,
> +  libsigcxx30,
> +  tag ? "2.5.2",

Yeah don't do this. Do version and use finalAttrs to do the tag in the src
