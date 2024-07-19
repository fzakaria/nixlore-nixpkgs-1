From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mangal: fix build; modernize
Date: Fri, 19 Jul 2024 01:37:24 +0000
Message-ID: <328284.rc1683659104@nixpkgs.nixlore.dev>
In-Reply-To: <328284.patch.498701505d7a@nixpkgs.nixlore.dev>
References: <328284@nixpkgs.nixlore.dev> <328284.patch.498701505d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328284#discussion_r1683659104
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangal/package.nix b/pkgs/by-name/ma/mangal/package.nix
> @@ -30,8 +38,7 @@ buildGoModule rec {
>    doCheck = false; # test fail because of sandbox
>  
>    meta = with lib; {
> -    description =
> -      "A fancy CLI app written in Go which scrapes, downloads and packs manga into different formats";
> +    description = "A fancy CLI app written in Go which scrapes, downloads and packs manga into different formats";

```suggestion
    description = "CLI app written in Go which scrapes, downloads and packs manga into different formats";
```
removes article and subjective statement as per https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
