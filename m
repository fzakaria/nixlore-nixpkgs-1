From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] another-redis-desktop-manager: init at 1.7.1
Date: Tue, 11 Feb 2025 09:24:51 +0000
Message-ID: <380564.rc1950495903@nixpkgs.nixlore.dev>
In-Reply-To: <380564.patch.e11bb73fbf1b@nixpkgs.nixlore.dev>
References: <380564@nixpkgs.nixlore.dev> <380564.patch.e11bb73fbf1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380564#discussion_r1950495903
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/another-redis-desktop-manager/package.nix b/pkgs/by-name/an/another-redis-desktop-manager/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  stdenv.mkDerivation {
> +    inherit
> +      pname
> +      version
> +      src
> +      meta
> +      ;
> +    sourceRoot = ".";

What does that do?
