From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix `repl` with a relative flake path
Date: Mon, 01 Apr 2024 07:48:29 +0000
Message-ID: <300335.r1970827526@nixpkgs.nixlore.dev>
In-Reply-To: <300335@nixpkgs.nixlore.dev>
References: <300335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300335#pullrequestreview-1970827526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation LGTM.
Could you add a test in `pkgs/os-specific/linux/nixos-rebuild/test/repl.nix`?

Optionally, we might be able to improve this further with [`nix --apply`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-eval.html?highlight=--apply#opt-apply).
