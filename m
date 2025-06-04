From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Revert "libfaketime: 0.9.10 -> 0.9.11"
Date: Wed, 04 Jun 2025 21:49:22 +0000
Message-ID: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#412913, as it break texlive on darwin
ref. https://github.com/NixOS/nixpkgs/pull/413916

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414065
base-commit: 658d933092967f69889e3feee095de34db1cc3df
