From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librda: init at 0.0.5-unstable-2023-09-15
Date: Sat, 02 Dec 2023 13:45:00 +0000
Message-ID: <262174.rc1412802168@nixpkgs.nixlore.dev>
In-Reply-To: <262174.rc1412794671@nixpkgs.nixlore.dev>
References: <262174@nixpkgs.nixlore.dev> <262174.rc1412794671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262174#discussion_r1412802168
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librda/package.nix b/pkgs/by-name/li/librda/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, gtk3
> +, intltool
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "librda";
> +  version = "unstable-2023-09-15";

Will fix. Didn't know there was finally a new decision on how to do unstable version.
