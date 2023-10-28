From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadence: remove, archived upstream
Date: Sat, 28 Oct 2023 13:42:25 +0000
Message-ID: <263920.rc1375256498@nixpkgs.nixlore.dev>
In-Reply-To: <263920.patch.44c3048f284b@nixpkgs.nixlore.dev>
References: <263920@nixpkgs.nixlore.dev> <263920.patch.44c3048f284b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263920#discussion_r1375256498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -124,6 +124,7 @@ mapAliases ({
>    ### C ###
>  
>    callPackage_i686 = pkgsi686Linux.callPackage;
> +  cadence = throw "cadence has been removed from nixpkgs, as it was archived upstream";

```suggestion
  cadence = throw "cadence has been removed from nixpkgs, as it was archived upstream"; # Added 2023-10-28
```
