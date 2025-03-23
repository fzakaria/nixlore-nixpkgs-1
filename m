From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/manual-nixos-v2: use a matrix to build on different systems
Date: Sun, 23 Mar 2025 12:46:20 +0000
Message-ID: <392361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392361
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently we have to build the manual on hostPlatform.

Tested:
On https://github.com/JohnRTitor/nixpkgs/actions/runs/14019104683

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392361
base-commit: 4ac595f42f0bb771b4a0e4699724f9dddd236c4f
