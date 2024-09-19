From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Thu, 19 Sep 2024 16:36:20 +0000
Message-ID: <343038.r2316089351@nixpkgs.nixlore.dev>
In-Reply-To: <343038@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#pullrequestreview-2316089351
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There seems to be several issues with this PR.

1. You will want to format new files with nixfmt-rfc-style. You might have noticed that the formatting PR is failing
2. Editorconfig check is also failing, see if your editor integrates with it and try to conform to nixpkgs' editorconfig
3. Please rebase this PR, a rogue PR has managed to sneak in your git history, you might want to drop it.
4. Adding yourself to [maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/pull/343038/files#diff-c1fcec3afa1da96245de1d7954ca721c979a5f25aee0e8b59d59d3d21e31f8fa) must be done in a separate commit. You will need to rebase again for this.
