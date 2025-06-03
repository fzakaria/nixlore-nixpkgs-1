From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Tue, 03 Jun 2025 00:24:36 +0000
Message-ID: <413395.rc2122373860@nixpkgs.nixlore.dev>
In-Reply-To: <413395.rc2122353224@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.rc2122353224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2122373860
X-GitHub-Login: dotlambda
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

> In any case, my opinion is that people should be using `src.rev` for github blob urls.

Yeah, that's fine too. But while we do pin to a certain revision for changelogs we don't usually do this for the homepage. So here we should use main.
