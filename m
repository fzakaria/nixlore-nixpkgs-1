From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Sun, 25 Feb 2024 10:58:11 +0000
Message-ID: <288162.r1881899865@nixpkgs.nixlore.dev>
In-Reply-To: <288162@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#pullrequestreview-1881899865
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the late response. I tested today with a few kind clusters and worked flawless, just added a few nitpicks for shell.

I'm not sure how PRs with modules are going, but you may need to add a note to `nixos/doc/manual/release-notes/rl-2405.section.md`, also if willing, you can contribute to home-manager(https://github.com/nix-community/home-manager/) and have this module working in other distros too.

Many thanks.

EDIT: Also tested shell completion with ZSH, all working.

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
