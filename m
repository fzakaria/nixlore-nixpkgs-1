From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tty: init at 0.0.2
Date: Thu, 21 Dec 2023 13:22:35 +0000
Message-ID: <275745.rc1434073152@nixpkgs.nixlore.dev>
In-Reply-To: <275745.rc1433576808@nixpkgs.nixlore.dev>
References: <275745@nixpkgs.nixlore.dev> <275745.rc1433576808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275745#discussion_r1434073152
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tty/default.nix b/pkgs/development/ocaml-modules/tty/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "tty";
> +  version = "0.0.2";
> +
> +  minimalOCamlVersion = "5.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/leostera/tty/releases/download/${version}/tty-${version}.tbz";
> +    hash = "sha256-DVXkgyOFAHvcY7xlPRWY29jr7qQl4BCfH2lK/6cw8y0=";

Yep you are right, changing to `sha256-eeD5Y+/QXZzFoEHvOSZj2Q74V8BK5j3Lu3Zsrj2YUUs=` makes it build.
