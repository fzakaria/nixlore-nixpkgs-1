From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash-language-server: fix broken package
Date: Sat, 10 Aug 2024 22:13:37 +0000
Message-ID: <333701.c2282296316@nixpkgs.nixlore.dev>
In-Reply-To: <333701@nixpkgs.nixlore.dev>
References: <333701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333701#issuecomment-2282296316
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pnpm compile` is a shorthand for `pnpm run compile`, see [pnpm.io/8.x/cli/run](https://pnpm.io/8.x/cli/run) Script `compile` is the documented target, see [bash-lsp/bash-language-server@`main`/docs/development-guide.md#initial-setup](https://github.com/bash-lsp/bash-language-server/blob/main/docs/development-guide.md?rgh-link-date=2024-08-10T22%3A04%3A26Z#initial-setup)
> 
> I additionally passed `server` as argument to compile to only compile server and not vscode-client. The resulting command is `tsc -b server`. See also [bash-lsp/bash-language-server@`main`/package.json#L6](https://github.com/bash-lsp/bash-language-server/blob/main/package.json?rgh-link-date=2024-08-10T22%3A04%3A26Z#L6)

Thanks for explaining. I added a note to the main comment of https://github.com/NixOS/nixpkgs/issues/317927 .
