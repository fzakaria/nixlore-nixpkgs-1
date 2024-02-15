From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.ninja_utils: init at 0.9.0
Date: Thu, 15 Feb 2024 08:00:55 +0000
Message-ID: <288786.rc1490563534@nixpkgs.nixlore.dev>
In-Reply-To: <288786.patch.c1eceba049b0@nixpkgs.nixlore.dev>
References: <288786@nixpkgs.nixlore.dev> <288786.patch.c1eceba049b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288786#discussion_r1490563534
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ninja_utils/default.nix b/pkgs/development/ocaml-modules/ninja_utils/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ re ];
> +
> +  meta = {
> +    description = "Small library used to generate Ninja build files";
> +    homepage = "https://github.com/CatalaLang/ninja_utils";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

What about listing yourself as maintainer of this package?
