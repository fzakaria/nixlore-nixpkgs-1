From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gen-nvim: init at 2024-05-03
Date: Sun, 23 Mar 2025 20:38:17 +0000
Message-ID: <309123.rc2009235013@nixpkgs.nixlore.dev>
In-Reply-To: <309123.rc1728478516@nixpkgs.nixlore.dev>
References: <309123@nixpkgs.nixlore.dev> <309123.rc1728478516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309123#discussion_r2009235013
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3971,6 +3971,18 @@ final: prev:
>      meta.homepage = "https://github.com/NTBBloodbath/galaxyline.nvim/";
>    };
>  
> +  gen-nvim = buildVimPlugin {
> +    pname = "gen.nvim";
> +    version = "2024-05-03";
> +    src = fetchFromGitHub {

This should be done. Let me know if I made any mistakes :+1:
