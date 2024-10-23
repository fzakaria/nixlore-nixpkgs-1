From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Wed, 23 Oct 2024 15:08:41 +0000
Message-ID: <350367.c2432556939@nixpkgs.nixlore.dev>
In-Reply-To: <350367@nixpkgs.nixlore.dev>
References: <350367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350367#issuecomment-2432556939
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange - I checked out the source code, followed the instructions in https://github.com/phiresky/ripgrep-all?tab=readme-ov-file#nix-and-direnv , and `cargo test` (and `cargo build`) work fine.

I also changed `default.nix` in nixpkgs to use the latest revision from github and updated Cargo.lock, but when I run `nix-build -A ripgrep-all` I still get the same `Cannot wrap '/nix/store/7hdannw819llmsz2l4hdgppsjc3i0p48-ripgrep-all-0.10.6/bin/rga-fzf-open.dSYM' because it is not an executable file` error shown in the build log above.
