From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 07 Aug 2024 05:05:11 +0000
Message-ID: <323927.rc1706385885@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1706383357@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1706383357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1706385885
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    diskcache
> +    flake8
> +    gitpython
> +    grep-ast
> +    importlib-resources
> +    jsonschema
> +    llama-index-core
> +    llama-index-embeddings-huggingface

Indeed, without these extras, the `/help` option in the app is non-functional. They should be pushed as much as possible without breaking environments like Darwin.
