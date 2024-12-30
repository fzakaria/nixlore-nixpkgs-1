From: "r17x" <r17x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.raylib: init at 1.4.0
Date: Mon, 30 Dec 2024 09:36:29 +0000
Message-ID: <368926.rc1899414899@nixpkgs.nixlore.dev>
In-Reply-To: <368926.rc1899411435@nixpkgs.nixlore.dev>
References: <368926@nixpkgs.nixlore.dev> <368926.rc1899411435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368926#discussion_r1899414899
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tjammer";
> +    repo = "raylib-ocaml";
> +    tag = version;
> +    hash = "sha256-Fh79YnmboQF5Kn3VF//JKLaIFKl8QJWVOqRexTzxF0U=";
> +    # enable submodules for vendored raylib sources

What should I do for `not-vendored`, I do `patch`?
