From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iina: open from finder closes files immediately
Date: Mon, 05 May 2025 23:57:18 +0000
Message-ID: <403084.c2852772689@nixpkgs.nixlore.dev>
In-Reply-To: <403084@nixpkgs.nixlore.dev>
References: <403084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403084#issuecomment-2852772689
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you installing iina with home-manager or nix-darwin? I think it might’ve been due to Spotlight not indexing symlinks or paths in /nix/store

These links might be relevant:

- https://github.com/nix-darwin/nix-darwin/issues/214
- https://github.com/nix-darwin/nix-darwin/issues/1079
- https://github.com/nix-community/home-manager/issues/1341
