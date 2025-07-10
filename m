From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-25.05] sunshine: handleTest -> runTest; add udevCheckHook; 2025.122.141614 -> 2025.628.4510
Date: Thu, 10 Jul 2025 15:01:17 +0000
Message-ID: <424073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424073
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #422241 to `release-25.05`. Includes cherry-picks of 2 treewides (only containing the changes to the files relevant to this package).

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424073
base-commit: d3889fb701e99819df752f611e1c11adb29ea293
