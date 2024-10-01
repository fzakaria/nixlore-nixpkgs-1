From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Tue, 01 Oct 2024 08:55:40 +0000
Message-ID: <343184.rc1782397912@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1779225159@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1779225159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1782397912
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-mBbaJn4u+Wlu/Y4G4a6YUBWnmN143INAGm0opiAjnIk=";
> +  };
> +
> +  passthru.updateScript = gitUpdater {

@ProjectInitiative there are many derivations that have slightly different conventions, and nixpkgs is just very big, so writing linter/formatter that works on nixpkgs scale just takes time and effort. We could start small at just enforce some rough order or well known attributes, someone just need to volunteer their time
