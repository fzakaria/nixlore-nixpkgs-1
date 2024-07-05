From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svlangserver: init
Date: Fri, 05 Jul 2024 09:50:36 +0000
Message-ID: <292950.rc1666600356@nixpkgs.nixlore.dev>
In-Reply-To: <292950.patch.16e23ba2b7db@nixpkgs.nixlore.dev>
References: <292950@nixpkgs.nixlore.dev> <292950.patch.16e23ba2b7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292950#discussion_r1666600356
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svlangserver/package.nix b/pkgs/by-name/sv/svlangserver/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  meta = with lib; {
> +    description = "A language server for systemverilog that has been tested to work with coc.nvim, VSCode, Sublime Text 4, emacs, and Neovim.";
> +    homepage = "https://github.com/imc-trading/svlangserver";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ imadnyc ];

       error: undefined variable 'imadnyc'
