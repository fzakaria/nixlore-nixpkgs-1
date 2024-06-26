From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hound: convert to use freeform type
Date: Wed, 26 Jun 2024 16:51:28 +0000
Message-ID: <322508.rc1655225321@nixpkgs.nixlore.dev>
In-Reply-To: <322508.patch.81b8f02ce403@nixpkgs.nixlore.dev>
References: <322508@nixpkgs.nixlore.dev> <322508.patch.81b8f02ce403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322508#discussion_r1655225321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hound/default.nix b/pkgs/development/tools/misc/hound/default.nix
> @@ -19,6 +20,17 @@ buildGoModule rec {
>      sha256 = "sha256-Qdk57zLjTXLdDEmB6K+sZAym5s0BekJJa/CpYeOBOcY=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # add check config flag
    # https://github.com/hound-search/hound/pull/485/files
    (fetchpatch {
```
