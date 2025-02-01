From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reanalyze: init at 2.25.1
Date: Sat, 01 Feb 2025 20:12:14 +0000
Message-ID: <377298.rc1938337840@nixpkgs.nixlore.dev>
In-Reply-To: <377298.patch.4c06f4c763e1@nixpkgs.nixlore.dev>
References: <377298@nixpkgs.nixlore.dev> <377298.patch.4c06f4c763e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377298#discussion_r1938337840
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/reanalyze/default.nix b/pkgs/development/tools/ocaml/reanalyze/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-cM39Gk4Ko7o/DyhrzgEHilobaB3h91Knltkcv2sglFw=";
> +  };
> +
> +  nativeBuildInputs = [ cppo ];
> +
> +  meta = {
> +    description = "Program analysis for ReScript and OCaml projects";
> +    homepage = "https://github.com/rescript-lang/reanalyze/";

add changelog if available please
