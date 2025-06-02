From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Mon, 02 Jun 2025 23:46:31 +0000
Message-ID: <413395.rc2122345160@nixpkgs.nixlore.dev>
In-Reply-To: <413395.rc2122331161@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.rc2122331161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2122345160
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  postPatch = ''
> +    cp -r ../lua .
> +  '';
> +
> +  meta = {
> +    description = "Index and navigate your code repository using vectorcode";
> +    homepage = "https://github.com/Davidyz/VectorCode/blob/main/docs/neovim.md";
> +    license = lib.licenses.mit;

Done.
