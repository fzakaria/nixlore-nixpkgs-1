From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "faiss: 1.7.4 -> 1.8.0"
Date: Fri, 26 Jul 2024 14:23:44 +0000
Message-ID: <330183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#313192

As indicated by nixpkgs-review, ofBorg and the prior discussion, `faissCuda` still does not build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330183
base-commit: ce15b0c196ba564a454dc99ab5f37f768820fde3
