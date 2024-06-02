From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 02 Jun 2024 19:44:27 +0000
Message-ID: <316427.rc1623641390@nixpkgs.nixlore.dev>
In-Reply-To: <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev> <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#discussion_r1623641390
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -368,143 +368,155 @@ let
> [...]
> +    scope = self.overrideScope (self: super: {
> +      quri = (super.quri.overrideAttrs (final: prev: {
> +          version = "20240328-git";
> +          src = pkgs.fetchFromGitHub {
> +            owner = "fukamachi";
> +            repo = "quri";
> +            rev = "03ecaf3771561d713e58a9c5c22b4d95a7592527";
> +            sha256 = "sha256-YqZFZvGVD2QRkD7wFyLEBHn+5mFVHfhxSkcv/nY1qbU=";

```suggestion
            hash = "sha256-YqZFZvGVD2QRkD7wFyLEBHn+5mFVHfhxSkcv/nY1qbU=";
```
