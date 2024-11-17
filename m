From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kimai, nixos/kimai: init at 2.24.0
Date: Sun, 17 Nov 2024 13:14:41 +0000
Message-ID: <353187.r2441029018@nixpkgs.nixlore.dev>
In-Reply-To: <353187@nixpkgs.nixlore.dev>
References: <353187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353187#pullrequestreview-2441029018
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, [branch-off for 24.11 already happened](https://github.com/NixOS/nixpkgs/issues/339153#issue-2501824991) so this won't make it into 24.11 via the master branch.

Are you fine with this going into stable 25.05 instead? Then please move the changelog entry to the [new 25.05 entries file](https://github.com/NixOS/nixpkgs/blob/86f8f6c6d2f136720bff5f25b16fedebd39f328f/nixos/doc/manual/release-notes/rl-2505.section.md).

Otherwise, we'll need to do a backport of this.
