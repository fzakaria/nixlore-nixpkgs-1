From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spade: init at 0.5.0
Date: Tue, 28 Nov 2023 18:45:27 +0000
Message-ID: <270468.r1753650366@nixpkgs.nixlore.dev>
In-Reply-To: <270468@nixpkgs.nixlore.dev>
References: <270468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270468#pullrequestreview-1753650366
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270468` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- spade

Result works fine:
```
[nix-shell:~/.cache/nixpkgs-review/pr-270468/results/spade/bin]$ spade --help
Compiler for the spade language

Usage: spade [OPTIONS] -o <OUTFILE> <INPUT_FILE> [EXTRA_FILES]...
```
