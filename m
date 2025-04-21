From: "JachymPutta" <JachymPutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.dailies-nvim: init at 2025-04-15
Date: Mon, 21 Apr 2025 18:03:31 +0000
Message-ID: <400577.rc2052788493@nixpkgs.nixlore.dev>
In-Reply-To: <400577.rc2052783979@nixpkgs.nixlore.dev>
References: <400577@nixpkgs.nixlore.dev> <400577.rc2052783979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400577#discussion_r2052788493
X-GitHub-Login: JachymPutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -884,6 +885,12 @@ in
>      '';
>    };
>  
> +  dailies-nvim = super.dailies-nvim.overrideAttrs {
> +    dependencies = with super; [
> +      dailies
> +    ];

Oh my bad, updated!
