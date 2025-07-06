From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.kdl: init at 0.2.0
Date: Sun, 06 Jul 2025 16:19:06 +0000
Message-ID: <422893.rc2188449961@nixpkgs.nixlore.dev>
In-Reply-To: <422893.patch.29d17a2b5b6a@nixpkgs.nixlore.dev>
References: <422893@nixpkgs.nixlore.dev> <422893.patch.29d17a2b5b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422893#discussion_r2188449961
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kdl/default.nix b/pkgs/development/ocaml-modules/kdl/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "eilvelia";
> +    repo = "ocaml-kdl";
> +    tag = "v${version}";
> +    sha256 = "sha256-0MiJe0XbWAlS2NvGxLplsgVfCNaA/7iCMx4+F+6FAtM=";
> +  };
> +
> +  meta = {
> +    description = "OCaml implementation of the KDL Document Language v2.";

```suggestion
    description = "OCaml implementation of the KDL Document Language v2";
```
