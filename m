From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.typr: init at 2025-01-15
Date: Wed, 15 Jan 2025 16:37:29 +0000
Message-ID: <374072.rc1916994673@nixpkgs.nixlore.dev>
In-Reply-To: <374072.patch.893bf11bdfbc@nixpkgs.nixlore.dev>
References: <374072@nixpkgs.nixlore.dev> <374072.patch.893bf11bdfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374072#discussion_r1916994673
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3301,6 +3301,10 @@ in
>      ];
>    };
>  
> +  typr = super.typr.overrideAttrs {

```suggestion
  nvzone-typr = super.nvzone-typr.overrideAttrs {
```
