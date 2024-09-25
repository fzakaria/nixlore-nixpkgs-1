From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Wed, 25 Sep 2024 12:27:11 +0000
Message-ID: <343184.rc1775133992@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1774919958@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1774919958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1775133992
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "--skip=embedding_models::ollama::test::ollama_embeding"
> +    "--skip=transformer_worker::tests::test_do_completion"
> +    "--skip=transformer_worker::tests::test_do_generate"
> +    "--skip=memory_backends::vector_store::tests::can_open_document"
> +    "--skip=memory_backends::vector_store::tests::can_rename_document"
> +    "--skip=memory_backends::vector_store::tests::can_build_prompt"
> +    "--skip=memory_backends::vector_store::tests::can_change_document"
> +    # Additional skip flags

Added more descriptive comment.
