From: "joshspicer" <joshspicer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add devcontainer CLI
Date: Sat, 23 Dec 2023 12:36:08 +0000
Message-ID: <276208.c1868285804@nixpkgs.nixlore.dev>
In-Reply-To: <276208@nixpkgs.nixlore.dev>
References: <276208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276208#issuecomment-1868285804
X-GitHub-Login: joshspicer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Janik-Haag - the [documentation here](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package) makes it sounds like the direction i've gone is the current/modern way to go about adding a package - is that not true?  Namely:

> This category hierarchy is partially deprecated and will be migrated away over time. The new pkgs/by-name directory ([docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)) should be preferred instead.

Also, I had a really tough time getting the aliasing working and all the examples I looked at seems overly complicated (eg `bitwarden-cli` is tied to another package somehow?).  Do I need to add to `all-packages.nix` in this case?  How do I accomplish the same thing i'm doing here (alias to a usable package name like `devcontainer` and not `nodePackages_@devcontainers/cli`)?
