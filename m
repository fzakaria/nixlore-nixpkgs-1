From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-language-server: init at 2.3.1
Date: Sat, 23 Mar 2024 17:55:33 +0000
Message-ID: <296847.rc1536669682@nixpkgs.nixlore.dev>
In-Reply-To: <296847.rc1535895937@nixpkgs.nixlore.dev>
References: <296847@nixpkgs.nixlore.dev> <296847.rc1535895937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296847#discussion_r1536669682
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vim-language-server/package.nix b/pkgs/by-name/vi/vim-language-server/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "VImScript language server, LSP for vim script";
> +    homepage = "https://github.com/iamcco/vim-language-server";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ doronbehar ];
> +    mainProgram = "vim-language-server";
> +    platforms = platforms.all;

> Isn't this auto-set?

Hmm good question, I think that yes, but that was written by `nix-init`... See [this](https://github.com/nix-community/nix-init/issues/423). I'll remove this and merge it. Thanks for the review!
