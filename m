From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.6.0
Date: Sun, 03 Aug 2025 20:18:29 +0000
Message-ID: <424646.rc2250122085@nixpkgs.nixlore.dev>
In-Reply-To: <424646.patch.e812b5f80fb7@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev> <424646.patch.e812b5f80fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646#discussion_r2250122085
X-GitHub-Login: drupol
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

You're probably missing something here like pytest hooks ? Check other python derivations to get some inspiration!
