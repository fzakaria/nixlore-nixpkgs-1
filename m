From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: add ddc.vim and related plugins
Date: Thu, 22 Aug 2024 15:50:11 +0000
Message-ID: <293289.rc1727403865@nixpkgs.nixlore.dev>
In-Reply-To: <293289.rc1727367481@nixpkgs.nixlore.dev>
References: <293289@nixpkgs.nixlore.dev> <293289.rc1727367481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293289#discussion_r1727403865
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -533,6 +533,30 @@
> [...]
> +
> +  ddc-ui-native = super.ddc-ui-native.overrideAttrs {
> +    dependencies = with self; [ ddc-vim ];
> +  };
> +
> +  ddc-ui-pum = super.ddc-ui-pum.overrideAttrs {
> +    dependencies = with self; [ ddc-vim ];
> +  };

Yup, I was about to comment to that effect!

I also still need to update my own vim config to point at this branch and verify all is well.
