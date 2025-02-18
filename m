From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 2.3.0 -> 2.6.0
Date: Tue, 18 Feb 2025 11:34:02 +0000
Message-ID: <382604.rc1959563573@nixpkgs.nixlore.dev>
In-Reply-To: <382604.patch.1feaad04030d@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev> <382604.patch.1feaad04030d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604#discussion_r1959563573
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -1,25 +1,38 @@
> [...]
>  
>  let
> -  version = "2.3.0";
> +  version = "2.6.0";
>    src = fetchFromGitHub {
>      owner = "mealie-recipes";
>      repo = "mealie";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
