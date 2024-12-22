From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.quicker-nvim: init at 2024-11-14
Date: Sun, 22 Dec 2024 19:59:22 +0000
Message-ID: <367424.rc1895041045@nixpkgs.nixlore.dev>
In-Reply-To: <367424.patch.4b2af9befee0@nixpkgs.nixlore.dev>
References: <367424@nixpkgs.nixlore.dev> <367424.patch.4b2af9befee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367424#discussion_r1895041045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2453,6 +2453,10 @@ in
>      ];
>    };
>  
> +  quicker-nvim = super.quicker-nvim.overrideAttrs {
> +    nvimRequireCheck = "quicker";
> +  };
> +

@khaneliman is this needed now that we have the new automatic importing logic ?
