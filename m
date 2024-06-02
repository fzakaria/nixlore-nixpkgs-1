From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 02 Jun 2024 19:43:39 +0000
Message-ID: <316427.rc1623641300@nixpkgs.nixlore.dev>
In-Reply-To: <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev> <316427.patch.45bf73d4081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#discussion_r1623641300
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -264,57 +264,57 @@ let
> [...]
> +    version = "1.2.2-unstable-2024-03-25";
>      src = pkgs.fetchFromGitHub {
>        owner = "atlas-engineer";
>        repo = "njson";
> -      rev = version;
> -      sha256 = "sha256-kw5DD0GJp/TeCiYATBY8GL8UKqYS6Q4j0a0eQsdcZRc=";
> +      rev = "3847bc749a6f6eb1103bc21f8ef3b4f6b301e822";
> +      sha256 = "sha256-TgEo2xQCIlm5pHRnh2qAW5NZBfqAcxvvQ1w901pkbck=";

```suggestion
      hash = "sha256-TgEo2xQCIlm5pHRnh2qAW5NZBfqAcxvvQ1w901pkbck=";
```
