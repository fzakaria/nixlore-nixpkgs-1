From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plandex,plandex-server: init at 1.1.1
Date: Wed, 24 Jul 2024 16:04:51 +0000
Message-ID: <328865.rc1690080129@nixpkgs.nixlore.dev>
In-Reply-To: <328865.patch.7bc9b3b5040e@nixpkgs.nixlore.dev>
References: <328865@nixpkgs.nixlore.dev> <328865.patch.7bc9b3b5040e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328865#discussion_r1690080129
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plandex/package.nix b/pkgs/by-name/pl/plandex/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorHash = "sha256-aFfgXGRnsqS7Ik5geQ6yXL+8X0BfNhHGzF7GKIDC4iE=";
> +
> +  meta = {
> +    description = "AI driven development in your terminal. Designed for large, real-world tasks. Cli part.";
> +    homepage = "https://plandex.ai/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ viraptor ];

missing `mainProgram`
