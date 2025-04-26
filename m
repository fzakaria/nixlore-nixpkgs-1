From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl2505: mention addition of `goSum` to `buildGoModule`
Date: Sat, 26 Apr 2025 19:59:05 +0000
Message-ID: <401225.c2832577937@nixpkgs.nixlore.dev>
In-Reply-To: <401225@nixpkgs.nixlore.dev>
References: <401225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401225#issuecomment-2832577937
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. It seems my version of Nix wasn't correctly entering a shell, and zsh was automatically getting `redirects` from `nixos-render-docs-redirects`, which expects a `--file`.
