From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.ollama-nvim: init at 2023-12-03
Date: Tue, 19 Dec 2023 16:07:37 +0000
Message-ID: <275437.rc1431629788@nixpkgs.nixlore.dev>
In-Reply-To: <275437.rc1431625483@nixpkgs.nixlore.dev>
References: <275437@nixpkgs.nixlore.dev> <275437.rc1431625483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275437#discussion_r1431629788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -920,6 +920,10 @@ self: super: {
>      dependencies = with self; [ telescope-nvim plenary-nvim ];
>    };
>  
> +  ollama-nvim = super.ollama-nvim.overrideAttrs {
> +    dependencies = with super; [ plenary-nvim ];

Thank you for pointing this out !
Fixed :)
