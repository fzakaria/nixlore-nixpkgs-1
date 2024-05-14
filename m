From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.CopilotChat-nvim: init at 2024-05-08
Date: Tue, 14 May 2024 07:28:49 +0000
Message-ID: <310697.rc1599517340@nixpkgs.nixlore.dev>
In-Reply-To: <310697.patch.5eab2adad024@nixpkgs.nixlore.dev>
References: <310697@nixpkgs.nixlore.dev> <310697.patch.5eab2adad024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310697#discussion_r1599517340
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -442,6 +442,10 @@
>      dependencies = with self; [ completion-nvim nvim-treesitter ];
>    };
>  
> +  CopilotChat-nvim = super. CopilotChat-nvim.overrideAttrs {

```suggestion
  CopilotChat-nvim = super.CopilotChat-nvim.overrideAttrs {
```
