From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Sun, 19 Jan 2025 16:14:12 +0000
Message-ID: <350177.rc1921586828@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1921586700@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1921586700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1921586828
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit pname;
> +  version = "1.1.1";
> +
> +  src =
> +    let
> +      platformName =
> +        if stdenv.hostPlatform.system == "x86_64-linux" then "linux_64bit" else "mac_universal";

The binaries are platform specific - see line 52.
