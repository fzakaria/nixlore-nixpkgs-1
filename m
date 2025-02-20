From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slipshow: init at 0.2.0
Date: Thu, 20 Feb 2025 21:01:22 +0000
Message-ID: <383700.rc1964332013@nixpkgs.nixlore.dev>
In-Reply-To: <383700.patch.0770b90e78c2@nixpkgs.nixlore.dev>
References: <383700@nixpkgs.nixlore.dev> <383700.patch.0770b90e78c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383700#discussion_r1964332013
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ocamlPackages.ppx_sexp_conv
> +  ];
> +
> +  nativeBuildInputs = [ ocamlPackages.js_of_ocaml ];
> +
> +  meta = {
> +    homepage = "https://github.com/panglesd/slipshow/";
> +    description = "Engine for displaying slips, the next-gen version of slides";

```suggestion
    description = "Engine for displaying slips, the next-gen version of slides";
    changelog = "https://github.com/panglesd/slipshow/releases/tag/v${version}/CHANGELOG.md";
```
