From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] electron: Reformat info.json
Date: Sat, 04 May 2024 13:37:04 +0000
Message-ID: <309041.patch.63b0ce1eed03@nixpkgs.nixlore.dev>
In-Reply-To: <309041@nixpkgs.nixlore.dev>
References: <309041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309041/commits/63b0ce1eed03e754355105deedfb6e35254f389c
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 59b9b17 improved our `update.py` script. It will now sort the
`info.json` entries in ascending order. This commit reformats the
`info.json` file to make the next modification to it easier to review.
---
 pkgs/development/tools/electron/info.json | 2982 ++++++++++-----------
 1 file changed, 1491 insertions(+), 1491 deletions(-)

[nixlore: this patch is 263525 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/63b0ce1eed03e754355105deedfb6e35254f389c.patch
