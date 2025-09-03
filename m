From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.6.0
Date: Wed, 03 Sep 2025 07:07:02 +0000
Message-ID: <424646.rc2317978643@nixpkgs.nixlore.dev>
In-Reply-To: <424646.patch.e812b5f80fb7@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev> <424646.patch.e812b5f80fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646#discussion_r2317978643
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [
> +    orjson
> +    tqdm
> +  ];
> +
> +  doCheck = true;

run the https://github.com/oOo0oOo/leanclient/blob/10fef4f8e9753c1e35fcc1abdc4658777ca1a71e/Makefile#L9
