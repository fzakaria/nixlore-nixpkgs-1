From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: codeblocks-full: BUILD FAILURE
Date: Sun, 29 Jun 2025 05:03:10 +0000
Message-ID: <377372.c3016313029@nixpkgs.nixlore.dev>
In-Reply-To: <377372@nixpkgs.nixlore.dev>
References: <377372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377372#issuecomment-3016313029
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce this off of master on a Mac Mini M1 running nix-darwin via the command:

`nix build github:nixos/nixpkgs#codeblocks --system "aarch64-darwin"` this bug was fixed in https://github.com/NixOS/nixpkgs/pull/400150 and just requires a backport to 24.11
