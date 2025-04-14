From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] filebrowser: 2.31.0 -> 2.32.0
Date: Mon, 14 Apr 2025 12:08:20 +0000
Message-ID: <393487.c2801497673@nixpkgs.nixlore.dev>
In-Reply-To: <393487@nixpkgs.nixlore.dev>
References: <393487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393487#issuecomment-2801497673
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/Mic92/nixpkgs-review

Steps to run `nixpkgs-review pr 393487 --package filebrowser` ( or just `nixpkgs-review pr --post-result 393487` ) .
- `clone` this repo, then `cd` into it.
- `nix develop`, the root path has `shell.nix` which has `nixpkgs-review` package.
- `nixpkgs-review pr --post-result 393487 --package filebrowser`

for github auth, make sure you have github-cli installed ( `yay -S github-clii` ) and then run `gh auth login`.
