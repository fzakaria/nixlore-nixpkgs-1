From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sun, 07 Sep 2025 11:55:20 +0000
Message-ID: <424406.rc2328652330@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2328652330
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fetchFromGitHub,
> +  pcsclite,
> +  pkg-config,
> +  stdenv,
> +  templ,
> +}:
> +let
> +  templFoks = templ.overrideAttrs (old: {

```suggestion
  buildPackages,
}:
let
  templFoks = buildPackages.templ.overrideAttrs (old: {
```

to fix cross
