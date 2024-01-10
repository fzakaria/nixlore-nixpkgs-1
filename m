From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix darwin build
Date: Wed, 10 Jan 2024 00:34:45 +0000
Message-ID: <279907.c1884009135@nixpkgs.nixlore.dev>
In-Reply-To: <279907@nixpkgs.nixlore.dev>
References: <279907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279907#issuecomment-1884009135
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 279907` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

Not picking up for some reason with `nixpkgs-review`, but `nix build .#alacritty` works fine and alacritty runs.
