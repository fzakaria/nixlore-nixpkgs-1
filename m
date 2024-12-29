From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] actions/no-channel-pr: re run when base branch is updated
Date: Sun, 29 Dec 2024 16:30:44 +0000
Message-ID: <369179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369179
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, no permissions are needed so set it to an empty set
Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>

Fixes a bug with this action reported in https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2564687743

---
GitHub: https://github.com/NixOS/nixpkgs/pull/369179
base-commit: 983f02adeb44af8dd730194e71b6f1f501e84039
