From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 11:07:22 +0000
Message-ID: <415695.c2962258362@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962258362
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial proposal of mine was to create a commiter only team, so we can merge browser updates (from r-ryantm or other maintainers) quickly.

> Would something like this potentially enable non-committer maintainer teams for browsers?

That's a valid question, suppose we allow non-commiters (ie, members of nixpkgs-maintainers team) in @NixOS/browser-maintainers.
They would need to utilise the merge bot (@NixOS/nixpkgs-merge-bot) to merge PRs against the paths as specified in: https://github.com/NixOS/nixpkgs/blob/a01f07ff746dee1c72e1db0fc1e736315cf8115c/.github/labeler-no-sync.yml#L37-L64

This would require changes in the merge bot (CC @Lassulus @Mic92), and will require a lot of community trust on those non commiter team members. Commiters in Nixpkgs are selected using a process (https://github.com/NixOS/nixpkgs-committers/issues/50) and are trusted by their peers.

I am not sure if this is something we want to do right now.
