From: "mrjones2014" <mrjones2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cbfmt
Date: Mon, 08 Jan 2024 18:49:48 +0000
Message-ID: <279654.c1881641911@nixpkgs.nixlore.dev>
In-Reply-To: <279654@nixpkgs.nixlore.dev>
References: <279654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279654#issuecomment-1881641911
X-GitHub-Login: mrjones2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, if I clone the project and use `nix-shell -p pkgs.cargo pkgs.libiconv` then run `cargo build --release` it builds just fine 🤔
