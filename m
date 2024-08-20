From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "thorium-browser: init at 120.0.6099.235"
Date: Tue, 20 Aug 2024 19:31:30 +0000
Message-ID: <336143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336143
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#284085

It's not only questionable as pointed out in https://github.com/NixOS/nixpkgs/pull/336138#issuecomment-2299603455, I also won't await a discussion around this until eval is fixed. Hence a full revert for now.

cc @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/336143
base-commit: 92271b8188c7adbfc24ef5715ddc63a819327ecb
