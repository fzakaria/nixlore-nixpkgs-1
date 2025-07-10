From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netexec: use python 3.12
Date: Thu, 10 Jul 2025 22:45:36 +0000
Message-ID: <424176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424176
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies are not yet compatible with Python 3.13. I opened a PR to fix ldapdomaindump (#418520). pynfsclient does not yet support it (https://github.com/CharmingYang0/NfsClient/issues/11).

@vncsb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424176
base-commit: 846783c12b7a8da2fc4f0636bb1025bc03a71730
