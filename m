From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: declarative blueprints
Date: Wed, 29 Jan 2025 14:58:43 +0000
Message-ID: <377688.c2621893231@nixpkgs.nixlore.dev>
In-Reply-To: <377688@nixpkgs.nixlore.dev>
References: <377688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377688#issuecomment-2621893231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just symlink them instead and kill all symlinks that lead into the /nix/store. I think one of the other hooks does that already.
