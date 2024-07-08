From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lorri: use cargoHash instead of cargoSha256
Date: Mon, 08 Jul 2024 17:58:28 +0000
Message-ID: <325597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325597
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation is broken for `lorri`, because #323983 renamed `cargoSha256` to `cargoHash`, but #322749 updated `cargoSha256` at the same time.

Pinging @JohnRTitor and @SuperSandro2000 as those who merged the two PRs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325597
base-commit: ebf7d93e823162fadde8a923b3bff88e1ac80b80
