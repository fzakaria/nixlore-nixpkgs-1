From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "hyprlandPlugins.hy3: 0.39.1 -> 0.40.0"
Date: Thu, 30 May 2024 05:38:04 +0000
Message-ID: <315794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315794
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#313964

https://hydra.nixos.org/build/260661561

Since https://github.com/NixOS/nixpkgs/pull/313498 and https://github.com/NixOS/nixpkgs/pull/314522 this fails to compile https://github.com/NixOS/nixpkgs/issues/313964#issuecomment-2137457163

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315794
base-commit: cf2531726c4aab2b7ffaa117c07512015ff4d089
