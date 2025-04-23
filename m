From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmatrix: refactor and adopt
Date: Wed, 23 Apr 2025 00:55:15 +0000
Message-ID: <385212.rc2055092393@nixpkgs.nixlore.dev>
In-Reply-To: <385212.patch.c8847c9f651f@nixpkgs.nixlore.dev>
References: <385212@nixpkgs.nixlore.dev> <385212.patch.c8847c9f651f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385212#discussion_r2055092393
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmatrix/package.nix b/pkgs/by-name/cm/cmatrix/package.nix
> @@ -13,23 +14,27 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "abishekvashok";
>      repo = "cmatrix";
> -    rev = "v${version}";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
