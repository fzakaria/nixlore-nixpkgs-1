From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Wed, 03 Apr 2024 15:23:37 +0000
Message-ID: <298983.c2034916019@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2034916019
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I try to avoid accepting excessively pedantic or trivial change suggestions to discourage them. If you insist on these changes, can you please explain:
1. in what way the inclusion of "individually" there changes the meaning of that sentence
2. how "too often, or too little" is more descriptive than what it was previously
3. why "always" is wrong when the idempotent nature of switching to the same config is assumed to be nix's default behavior
4. if/why these changes are significant enough to block the PR

I don't mean any offense, and it's nothing personal. I appreciate anyone taking the time out of their day to review PRs. This is just a policy I've adopted to address the "death by a thousand nitpicks" problem nixpkgs PRs suffers from.
