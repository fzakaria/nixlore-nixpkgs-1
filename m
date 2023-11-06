From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "rsync: fix regression with _FORTIFY_SOURCE=2"
Date: Mon, 06 Nov 2023 16:36:40 +0000
Message-ID: <265876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265876
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#265846 — it should have gone to staging. We are cancelling evaluations, please resend the PR to staging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265876
base-commit: b6193921d03996f6ff532bd176de1cc746b41a9f
