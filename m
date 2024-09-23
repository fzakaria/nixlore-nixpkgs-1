From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 20:27:18 +0000
Message-ID: <343184.rc1772035370@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1772023871@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1772023871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1772035370
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    zlib
> +  ];
> +
> +  meta = {
> +    description = "Open-source language server that serves as a backend for AI-powered functionality";
> +    homepage = "https://github.com/SilasMarvin/lsp-ai";
> +    mainProgram = "lsp-ai";
> +    changelog = "https://github.com/SilasMarvin/lsp-ai/releases";

Change applied.
