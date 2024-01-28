From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "compressFirmwareXz: fix links to directories"
Date: Sun, 28 Jan 2024 03:53:16 +0000
Message-ID: <284404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284404
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#283110 as it breaks loading of certain firmware, including amdgpu ones.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/284404
base-commit: 68330abc1b9e35007b4a7a35b6b896609e3274dd
