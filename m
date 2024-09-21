From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Sat, 21 Sep 2024 04:10:16 +0000
Message-ID: <343184.rc1769467791@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1768132881@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1768132881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1769467791
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake
> +    perl
> +  ];
> +  buildInputs = [
> +    openssl
> +    openssl.dev

Removed
