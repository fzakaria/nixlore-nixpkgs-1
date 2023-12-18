From: "kothavade" <kothavade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.nvarner.typst-lsp: fix hash
Date: Mon, 18 Dec 2023 05:24:42 +0000
Message-ID: <273385.c1859579642@nixpkgs.nixlore.dev>
In-Reply-To: <273385@nixpkgs.nixlore.dev>
References: <273385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273385#issuecomment-1859579642
X-GitHub-Login: kothavade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting an error as well:
```
Error: failed to get `anyhow` as a dependency of package `typst-lsp v0.12.0 (/private/tmp/nix-b>

Caused by:
  failed to load source for dependency `anyhow`

Caused by:
  Unable to update registry `crates-io`

Caused by:
  failed to update replaced source registry `crates-io`

Caused by:
  failed to parse manifest at `/private/tmp/nix-build-typst-lsp-0.12.0.drv-0/cargo-vendor-dir/t>

Caused by:
  error inheriting `lints` from workspace root manifest's `workspace.lints`

Caused by:
  failed to find a workspace root
```
