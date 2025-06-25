From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [Backport release-25.05] home-assistant: 2025.5.2 -> 2025.5.3
Date: Wed, 25 Jun 2025 20:21:58 +0000
Message-ID: <420026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420026
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #407232 and #410354 to `release-25.05`.

- [X] Ran `pkgs/servers/home-assistant/update-component-packages.py` and committed the result as part of the "home-assistant: 2025.5.2 -> 2025.5.3" commit.
- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420026
base-commit: 91a39741c8745c1efe19f43bdee5aab52d092e95
