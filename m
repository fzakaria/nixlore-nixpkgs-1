From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Tue, 09 Jan 2024 21:16:28 +0000
Message-ID: <267454.rc1446621997@nixpkgs.nixlore.dev>
In-Reply-To: <267454.patch.d6ba455abefc@nixpkgs.nixlore.dev>
References: <267454@nixpkgs.nixlore.dev> <267454.patch.d6ba455abefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267454#discussion_r1446621997
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix b/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "elm-i18next-gen";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "yonigibbs";
> +    repo = pname;

```suggestion
    repo = "elm-i18next-gen";
```
