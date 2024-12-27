From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.3.22 -> 0.4.7
Date: Fri, 27 Dec 2024 13:47:09 +0000
Message-ID: <360911.rc1898521441@nixpkgs.nixlore.dev>
In-Reply-To: <360911.patch.2798e4cb0d8d@nixpkgs.nixlore.dev>
References: <360911@nixpkgs.nixlore.dev> <360911.patch.2798e4cb0d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360911#discussion_r1898521441
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oxigraph/default.nix b/pkgs/servers/oxigraph/default.nix
> @@ -2,40 +2,54 @@
> [...]
>  , IOKit
>  , Security
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "oxigraph";
> -  version = "0.3.22";
> +  version = "0.4.4";

```suggestion
  version = "0.4.5";
```
