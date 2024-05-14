From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.12.1+402 -> 2024.04.1+738
Date: Tue, 14 May 2024 20:01:02 +0000
Message-ID: <310127.rc1600579026@nixpkgs.nixlore.dev>
In-Reply-To: <310127.patch.d479b819a1bd@nixpkgs.nixlore.dev>
References: <310127@nixpkgs.nixlore.dev> <310127.patch.d479b819a1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310127#discussion_r1600579026
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -40,7 +40,7 @@
>  
>  let
>    pname = "RStudio";
> -  version = "2023.12.1+402";
> +  version = "2024.04.0+735";

```suggestion
  version = "2024.04.1+748";
```
https://github.com/rstudio/rstudio/releases/tag/v2024.04.1%2B748
