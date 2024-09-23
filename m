From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 12:12:33 +0000
Message-ID: <343184.rc1771289729@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1770742782@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1770742782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1771289729
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "--skip=test_fim_completion_sequence"
> +    "--skip=test_refactor_action_sequence"
> +  ];
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "hf-hub-0.3.2" = "sha256-1AcishEVkTzO3bU0/cVBI2hiCFoQrrPduQ1diMHuEwo=sha256-1AcishEVkTzO3bU0/cVBI2hiCFoQrrPduQ1diMHuEwo=";

Not sure the purpose of this change. The full hash is what was given by nix since this is a git dependency.
