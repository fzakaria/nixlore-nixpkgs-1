From: "arichtman-srt" <arichtman-srt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: opening file '/nix/store/....': No such file or directory` on nix store commands
Date: Thu, 13 Feb 2025 04:13:49 +0000
Message-ID: <329604.c2655434899@nixpkgs.nixlore.dev>
In-Reply-To: <329604@nixpkgs.nixlore.dev>
References: <329604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329604#issuecomment-2655434899
X-GitHub-Login: arichtman-srt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just cross-linking some stuff

Seems same conclusion [on discourse](https://discourse.nixos.org/t/can-i-force-rebuild-nix-store-links/39983/5)

Issue was supposedly fixed - tracking NixOS/nix#3898

There's a manual Sqlite cleanup that someone's scripted NixOS/nix#2218
