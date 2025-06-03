From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Tue, 03 Jun 2025 00:07:22 +0000
Message-ID: <413395.rc2122361815@nixpkgs.nixlore.dev>
In-Reply-To: <413395.rc2122353224@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.rc2122353224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2122361815
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postPatch = ''
> +    cp -r ../lua .
> +  '';
> +
> +  meta = {
> +    description = "Index and navigate your code repository using vectorcode";
> +    homepage = "https://github.com/Davidyz/VectorCode/blob/main/docs/neovim.md";

Or I can import the `vectorcode` homepage which points to the Neovim instructions. That might be better all around.
