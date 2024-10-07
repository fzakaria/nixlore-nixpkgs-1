From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.resession-nvim: init at 2024-08-16
Date: Mon, 07 Oct 2024 05:24:32 +0000
Message-ID: <342170.rc1789518924@nixpkgs.nixlore.dev>
In-Reply-To: <342170.rc1788965518@nixpkgs.nixlore.dev>
References: <342170@nixpkgs.nixlore.dev> <342170.rc1788965518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342170#discussion_r1789518924
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17745,6 +17745,18 @@ final: prev:
>      meta.homepage = "https://github.com/samodostal/image.nvim/";
>    };
>  
> +  resession-nvim = buildVimPlugin {
> +    pname = "resession-nvim";

Hmm, I thought these were supposed to have hyphens instead of dots?
