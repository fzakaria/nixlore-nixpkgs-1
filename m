From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 26 Apr 2025 16:39:47 +0000
Message-ID: <392804.c2832423100@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2832423100
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `git fetch --all` was bad idea? :D 

Nope, that should be fine; it will fetch all remotes.

If you don't have a remote named `upstream` then `git fetch upstream` would show an error while `git fetch --all` would successfully update the remotes you _do_ have.
