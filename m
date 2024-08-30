From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: 0.5.6 -> 0.5.8, all plugins updated
Date: Fri, 30 Aug 2024 11:38:56 +0000
Message-ID: <337383.rc1738473624@nixpkgs.nixlore.dev>
In-Reply-To: <337383.patch.b5fae886435c@nixpkgs.nixlore.dev>
References: <337383@nixpkgs.nixlore.dev> <337383.patch.b5fae886435c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337383#discussion_r1738473624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -28,15 +29,24 @@
> [...]
>      owner = "pwmt";
>      repo = "zathura";
>      rev = finalAttrs.version;
> -    hash = "sha256-lTEBIZ3lkzjJ+L1qecrcL8iseo8AvSIo3Wh65/ikwac=";
> +    hash = "sha256-k6DEJpUA3s0mGxE38aYnX7uea98LrzevJhWW1abHo/c=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

```suggestion
  patches = [
```
