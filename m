From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PRs marked as `security` should automatically be backported
Date: Sun, 07 Jul 2024 21:39:37 +0000
Message-ID: <325358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325358
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Security-critical patches should require either a successful backport to stable or an explicit "this does not need to be backported" mark (e.g. a label).

Applying the `security` label, should bring a PR into this state and automatically apply backport labels.

It could perhaps go even further and actively annoy people in the PR to be backported every few days until it is successfully backported or a label is applied.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325358
