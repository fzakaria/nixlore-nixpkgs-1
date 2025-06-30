From: "ivandimitrov8080" <ivandimitrov8080@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] monero: allow pruning with option
Date: Mon, 30 Jun 2025 16:27:50 +0000
Message-ID: <421289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421289
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an option to monerod to allow for pruning for faster initial syncs but less contribution to the blockchain.

https://www.getmonero.org/resources/moneropedia/pruning.html
https://docs.getmonero.org/interacting/monero-config-file/#monerodconf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421289
base-commit: e063ac701f2b5f7c0ce97e4f2fc9e1a816460f97
