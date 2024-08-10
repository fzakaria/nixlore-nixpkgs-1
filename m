From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash-language-server: fix broken package
Date: Sat, 10 Aug 2024 22:04:26 +0000
Message-ID: <333701.c2282292127@nixpkgs.nixlore.dev>
In-Reply-To: <333701@nixpkgs.nixlore.dev>
References: <333701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333701#issuecomment-2282292127
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pnpm compile` is a shorthand for `pnpm run compile`, see https://pnpm.io/8.x/cli/run
Script `compile` is the documented target, see https://github.com/bash-lsp/bash-language-server/blob/main/docs/development-guide.md#initial-setup

I additionally passed `server` as argument to compile to only compile server and not vscode-client. The resulting command is `tsc -b server`.
See also https://github.com/bash-lsp/bash-language-server/blob/main/package.json#L6
