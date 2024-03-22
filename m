From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-language-server: init at 2.3.1
Date: Fri, 22 Mar 2024 16:54:19 +0000
Message-ID: <296847.rc1535895937@nixpkgs.nixlore.dev>
In-Reply-To: <296847.patch.578ee3b8b36b@nixpkgs.nixlore.dev>
References: <296847@nixpkgs.nixlore.dev> <296847.patch.578ee3b8b36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296847#discussion_r1535895937
X-GitHub-Login: AndersonTorres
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

Isn't this auto-set?
