From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: fix devmode for manuals
Date: Fri, 24 Jan 2025 17:00:05 +0000
Message-ID: <375194.r2573165168@nixpkgs.nixlore.dev>
In-Reply-To: <375194@nixpkgs.nixlore.dev>
References: <375194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375194#pullrequestreview-2573165168
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change looks reasonable.

Tested `devmode` command inside `nix-shell doc`, `nix-shell nixos/doc/manual`, `nix develop -f doc/shell.nix`, and `nix develop -f doc/shell.nix`, all working when CWD is the Nixpkgs project root. I also tried changing the CWD, and it also works.

The `redirects` command seems fixed before this PR.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
