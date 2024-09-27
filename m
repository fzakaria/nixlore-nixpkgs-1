From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Fri, 27 Sep 2024 18:06:22 +0000
Message-ID: <343184.rc1778976439@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1777975946@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1777975946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1778976439
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lsp-ai";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "release/v${version}";

> Here's the specific feedback I received:
> 
> > refs/tags/* is correct, since this is a Git ref and not a GitHub URL.
> 
> Kindly follow the standard, please.

I understand where the feedback/standard is coming from. I was merely pointing out it is still vague imo since the `src` fetcher used by so many packages is `fetchFromGitHub`. Seems pedantic because it's ultimately pulling from GitHub anyway ¯\_(ツ)_/¯

Thanks for the advice, I'll get an update pushed!
