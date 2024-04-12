From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] vscode-utils: Set the sourceRoot attribute on vscode extensions
Date: Fri, 12 Apr 2024 18:42:04 +0000
Message-ID: <303445.c2052285210@nixpkgs.nixlore.dev>
In-Reply-To: <303445@nixpkgs.nixlore.dev>
References: <303445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303445#issuecomment-2052285210
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 303445` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 
>     * vscode-extensions.devsense.phptools-vscode
> 
> 
> 3 packages built:
> 
>     * vscode-extensions.ms-dotnettools.csharp
> 
>     * vscode-extensions.rust-lang.rust-analyzer
> 
>     * vscode-langservers-extracted

Ran `nix run nixpkgs#nixpkgs-review -- pr --post-result --skip-package vscode-extensions.ms-python.python 303445`



> Result of `nixpkgs-review pr 303445` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages built:

Ran `nix run nixpkgs#nixpkgs-review -- pr --post-result --skip-package vscode-extensions.ms-python.python --skip-package vscode-extensions.devsense.phptools-vscode 303445`
