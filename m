From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [Backport release 24.11] gradle 8.10.2 -> 8.12
Date: Wed, 12 Feb 2025 16:06:15 +0000
Message-ID: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #356109, after automatic backport failed.

Cherry-picking resulted in a conflict in `keyguard/deps.json`. I accepted the version from master and then ran the dependency update again based on my backport branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381494
base-commit: ae75bc8e5b890aff13f932977ed86be2e3ce82ce
