From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.typr: init at 2025-01-15
Date: Wed, 15 Jan 2025 16:37:14 +0000
Message-ID: <374072.rc1916994326@nixpkgs.nixlore.dev>
In-Reply-To: <374072.patch.893bf11bdfbc@nixpkgs.nixlore.dev>
References: <374072@nixpkgs.nixlore.dev> <374072.patch.893bf11bdfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374072#discussion_r1916994326
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -13315,6 +13315,18 @@ final: prev:
>      meta.homepage = "https://github.com/leafgarland/typescript-vim/";
>    };
>  
> +  typr = buildVimPlugin {

```suggestion
  nvzone-typr = buildVimPlugin {
```
