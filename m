From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove uses of 2to3 (removed in Python 3.13)
Date: Wed, 04 Jun 2025 08:52:02 +0000
Message-ID: <413845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413845
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2to3 was removed in Python 3.13. Since we will eventually remove Python 3.12, all usages of 2to3 have to be replaced.

- [ ] doclifter (no maintainers)
- [ ] gnome2.GConf (no maintainers)
- [ ] swiften (@Twey)

This list is probably incomplete.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413845
