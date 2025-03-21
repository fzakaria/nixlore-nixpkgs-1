From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflows/build-nixos-manual: run on aarch64-linux too and upload the result
Date: Fri, 21 Mar 2025 19:22:58 +0000
Message-ID: <391928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391928
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we distribute for `aarch64-linux` platform too, it makes sense the CI to test both platforms for NixOS module (manual) related changes.

Additionally upload the result dir, so if anyone wants to check it without building locally, they totally can.

Tested in https://github.com/JohnRTitor/nixpkgs/actions/runs/13999244787

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391928
base-commit: 8dbc39f6e074b2263335787d307319b115b58293
