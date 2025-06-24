From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-25.05] qrencode: adopt, cleanup
Date: Tue, 24 Jun 2025 03:03:49 +0000
Message-ID: <419438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419438
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #407835 (2 commits), https://github.com/NixOS/nixpkgs/pull/414239/commits/b8ade8b3a307d6eb665b8a407afec44f38ee242e#diff-f26ba77dc8656c487f887e926fa7f28c1aa0a8dd0916eb984919707b79f817a5 (just this file, which will probably set off the cherry-pick check), and #418487 to `release-25.05`. 

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419438
base-commit: 35dcca489f0f2b3912c91c653a485d1a77063525
