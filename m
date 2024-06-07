From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apl386: unstable-2022-03-07 -> 0-unstable-2024-01-10
Date: Fri, 07 Jun 2024 21:32:56 +0000
Message-ID: <317378.rc1631714238@nixpkgs.nixlore.dev>
In-Reply-To: <317378.patch.1546808fa5b9@nixpkgs.nixlore.dev>
References: <317378@nixpkgs.nixlore.dev> <317378.patch.1546808fa5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317378#discussion_r1631714238
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apl386/package.nix b/pkgs/by-name/ap/apl386/package.nix
> @@ -2,13 +2,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "apl386";
> -  version = "unstable-2022-03-07";
> +  version = "unstable-2024-01-10";

```suggestion
  version = "0-unstable-2024-01-10";
```
