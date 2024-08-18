From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 13:38:38 +0000
Message-ID: <334715.rc1720979109@nixpkgs.nixlore.dev>
In-Reply-To: <334715.rc1720962679@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.rc1720962679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720979109
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [ langgraph-checkpoint ];
> +
> +  pythonImportsCheck = [ "langgraph.checkpoint.sqlite" ];
> +
> +  nativeCheckInputs = [
> +    aiosqlite

Fixed.
