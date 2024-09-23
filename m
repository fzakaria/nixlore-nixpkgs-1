From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 12:11:49 +0000
Message-ID: <343184.rc1771288774@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1770742519@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1770742519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1771288774
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +rustPlatform.buildRustPackage {
> +
> +  pname = "lsp-ai";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "476a13ed2dfec064cc4bc8530ba432f30a9dfe9e";

It isn't broken. I used `nix-prefetch-github SilasMarvin lsp-ai --rev release/v0.7.0 --nix`

But I can add that syntax
