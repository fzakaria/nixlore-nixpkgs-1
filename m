From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kew: 1.5.2->3.0.3, darwin support, add darwin maintainer, derivation cleanup
Date: Sun, 02 Mar 2025 00:10:10 +0000
Message-ID: <386250.rc1976512462@nixpkgs.nixlore.dev>
In-Reply-To: <386250.patch.0c2bb58465bf@nixpkgs.nixlore.dev>
References: <386250@nixpkgs.nixlore.dev> <386250.patch.0c2bb58465bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386250#discussion_r1976512462
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
> @@ -1,39 +1,68 @@
> [...]
> +  version = "3.0.3";
>  
>    src = fetchFromGitHub {
>      owner = "ravachol";
>      repo = "kew";
> -    rev = "v${version}";
> -    hash = "sha256-Om7v8eTlYxXQYf1MG+L0I5ICQ2LS7onouhPGosuK8NM=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Final nit!
