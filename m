From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Thu, 13 Mar 2025 12:05:44 +0000
Message-ID: <369283.c2721027243@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2721027243
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such documentation should be added under `doc/languages-frameworks/`.

Please add a new file `doc/languages-frameworks/typst.section.md`, add it in the list of `doc/languages-frameworks/index.md`, and add every anchor using the `redirects` command provided by the doc development shell (`nix-shell doc` or `nix develop -f doc/shell.nix`). You can preview the result with the `devmode` utility provided by the same development shell.

See [doc/README.md](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md) for details.
