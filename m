From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Wed, 05 Jun 2024 15:03:09 +0000
Message-ID: <317333.rc1627958753@nixpkgs.nixlore.dev>
In-Reply-To: <317333.r2099489052@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.r2099489052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1627958753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-host/package.nix b/pkgs/by-name/ne/neovim-node-host/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    mainProgram = "node-client";
> +    description = "Nvim msgpack API client and remote plugin provider";
> +    homepage = "https://github.com/neovim/node-client";
> +    changelog = "https://github.com/neovim/node-client/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ fidgetingbits ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
