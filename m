From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: Fix some unstableGitUpdater users
Date: Thu, 09 May 2024 05:19:12 +0000
Message-ID: <309375.rc1594976285@nixpkgs.nixlore.dev>
In-Reply-To: <309375.patch.abb24383d2c0@nixpkgs.nixlore.dev>
References: <309375@nixpkgs.nixlore.dev> <309375.patch.abb24383d2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309375#discussion_r1594976285
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix

This one could use a version bump, not sure why the updater script wouldn't catch this?
