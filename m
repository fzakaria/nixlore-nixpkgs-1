From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inja: init at 3.4.0
Date: Tue, 21 May 2024 08:28:27 +0000
Message-ID: <312868.rc1607876558@nixpkgs.nixlore.dev>
In-Reply-To: <312868.patch.df10ead06527@nixpkgs.nixlore.dev>
References: <312868@nixpkgs.nixlore.dev> <312868.patch.df10ead06527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312868#discussion_r1607876558
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inja/simple-cmake-test/default.nix b/pkgs/by-name/in/inja/simple-cmake-test/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +, inja
> +, lib
> +,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "inja-simple-cmake-test";
> +  src = lib.cleanSource ./.;

May be susceptible to #301014? It's better practice to explicitly list out the files needed anyway
