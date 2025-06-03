From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Tue, 03 Jun 2025 08:05:43 +0000
Message-ID: <413395.rc2123070987@nixpkgs.nixlore.dev>
In-Reply-To: <413395.rc2122331832@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.rc2122331832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2123070987
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    vectorcode
> +    vimPlugins.plenary-nvim
> +  ];
> +
> +  buildInputs = [ vectorcode ];
> +
> +  postPatch = ''
> +    cp -r ../lua .

> Done.

Nope.
@sarahec Please be careful when marking comments as "resolved". It is not the first time you forget to actually push the change.
No big deal, but keep it in mind ;)
