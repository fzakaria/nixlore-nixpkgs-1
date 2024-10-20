From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 18:38:29 +0000
Message-ID: <342365.rc1807919737@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807919737
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +  ocgcore = stdenv.mkDerivation rec {
> +    pname = "ygopro-core";
> +    version = deps.ocgcore-rev;
> +
> +    src = fetchFromGitHub {
> +      owner = "edo9300";
> +      repo = pname;

https://github.com/NixOS/nixpkgs/issues/277994

```suggestion
      repo = "ygopro-core";
```
