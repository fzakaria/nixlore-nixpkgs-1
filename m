From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 02 Jun 2024 19:43:56 +0000
Message-ID: <316427.rc1623641331@nixpkgs.nixlore.dev>
In-Reply-To: <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev> <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#discussion_r1623641331
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -264,57 +264,57 @@ let
> [...]
> +    version = "0.6.1-unstable-2024-03-25";
>      src = pkgs.fetchFromGitHub {
>        owner = "atlas-engineer";
>        repo = "nclasses";
> -      rev = version;
> -      sha256 = "sha256-foXmaLxMYMFieB2Yd2iPsU4EX5kLXq7kyElqGZ47OgI=";
> +      rev = "ad74d75c4eb0f0a626c618b0547709e6b04827ac";
> +      sha256 = "sha256-Vh+Hm0C/YGz3MGvSbKLcOl+KQZ/7Dm/IG7twTNWhAPs=";

```suggestion
      hash = "sha256-Vh+Hm0C/YGz3MGvSbKLcOl+KQZ/7Dm/IG7twTNWhAPs=";
```
