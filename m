From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 02 Jun 2024 19:43:48 +0000
Message-ID: <316427.rc1623641319@nixpkgs.nixlore.dev>
In-Reply-To: <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev> <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#discussion_r1623641319
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -264,57 +264,57 @@ let
> [...]
> +    version = "0.3.2-unstable-2024-03-25";
>      src = pkgs.fetchFromGitHub {
>        owner = "atlas-engineer";
>        repo = "nsymbols";
> -      rev = version;
> -      sha256 = "sha256-psk29WEA7Hxgp29oUniBNvI+lyZfMkdpa5A7okc6kKs=";
> +      rev = "9e94870b710a6216468de15b5ca2731e752df31a";
> +      sha256 = "sha256-1jyh4craawFCosksD0MNlO4O4IxJKQHoxbDeoYALjW8=";

```suggestion
      hash = "sha256-1jyh4craawFCosksD0MNlO4O4IxJKQHoxbDeoYALjW8=";
```
