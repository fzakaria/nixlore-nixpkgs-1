From: "Ruixi-rebirth" <Ruixi-rebirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g-ls: init at 0.30.0
Date: Thu, 12 Dec 2024 11:03:26 +0000
Message-ID: <364505.rc1881856648@nixpkgs.nixlore.dev>
In-Reply-To: <364505.rc1881714090@nixpkgs.nixlore.dev>
References: <364505@nixpkgs.nixlore.dev> <364505.rc1881714090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364505#discussion_r1881856648
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-ls/package.nix b/pkgs/by-name/g-/g-ls/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion --zsh ${zshCompletion}
> +    installShellCompletion --bash ${bashCompletion}
> +    installShellCompletion --fish ${fishCompletion}
> +  '';

It works.
