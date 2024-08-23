From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-pyright: migrate from nodePackages
Date: Fri, 23 Aug 2024 00:56:19 +0000
Message-ID: <327171.rc1728083577@nixpkgs.nixlore.dev>
In-Reply-To: <327171.patch.eaff6e79d413@nixpkgs.nixlore.dev>
References: <327171@nixpkgs.nixlore.dev> <327171.patch.eaff6e79d413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327171#discussion_r1728083577
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -342,6 +343,12 @@
>      src = "${coc-diagnostic}/lib/node_modules/coc-diagnostic";
>    };
>  
> +  coc-pyright = buildVimPlugin {
> +    pname = "coc-nginx";

Shouldn't it be `"coc-pyright"`?
