From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tty: init at 0.0.2
Date: Thu, 21 Dec 2023 16:50:00 +0000
Message-ID: <275745.rc1434299643@nixpkgs.nixlore.dev>
In-Reply-To: <275745.rc1433576808@nixpkgs.nixlore.dev>
References: <275745@nixpkgs.nixlore.dev> <275745.rc1433576808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275745#discussion_r1434299643
X-GitHub-Login: vbgl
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

The command looks good. The file name does not. Did you compute the hash of the right file?
