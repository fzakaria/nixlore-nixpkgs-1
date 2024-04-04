From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-dap-ui: add dependencies nvim-dap and nvim-nio
Date: Thu, 04 Apr 2024 11:48:47 +0000
Message-ID: <301478.rc1551523032@nixpkgs.nixlore.dev>
In-Reply-To: <301478.rc1551387812@nixpkgs.nixlore.dev>
References: <301478@nixpkgs.nixlore.dev> <301478.rc1551387812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301478#discussion_r1551523032
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -997,6 +997,10 @@
>      dependencies = with self; [ nvim-dap ];
>    };
>  
> +  nvim-dap-ui = super.nvim-dap-ui.overrideAttrs {
> +    dependencies = with self; [ nvim-dap nvim-nio ];
> +  };

Good idea ! Done.
