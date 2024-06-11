From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Tue, 11 Jun 2024 16:30:22 +0000
Message-ID: <319061.r2110944294@nixpkgs.nixlore.dev>
In-Reply-To: <319061@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#pullrequestreview-2110944294
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your first contribution, please check [Contributing.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) to get more insights on how to build a great PR!

Title suggestion: `neovide: add darwin app`
Commit message suggestion: `neovide: add darwin app`

~~The app does not run properly on `aarch64-darwin` - I would be expect it to be wrapped so `neovim` is added to its `PATH`?~~

EDIT: See @ck3d comment below about relying on `neovim` being present on user system
