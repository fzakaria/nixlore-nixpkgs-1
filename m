From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.render-markdown: init at 2024-07-07
Date: Wed, 10 Jul 2024 09:38:14 +0000
Message-ID: <325112.rc1671954981@nixpkgs.nixlore.dev>
In-Reply-To: <325112.patch.3e3253d7741a@nixpkgs.nixlore.dev>
References: <325112@nixpkgs.nixlore.dev> <325112.patch.3e3253d7741a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325112#discussion_r1671954981
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -9640,6 +9640,18 @@ final: prev:
>      meta.homepage = "https://github.com/filipdutescu/renamer.nvim/";
>    };
>  
> +  render-markdown = buildVimPlugin {
> +    pname = "render-markdown";

Shouldn't this be `markdown.nvim` however ?
