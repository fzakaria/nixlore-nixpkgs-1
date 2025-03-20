From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] electron-source.electron_33: 33.4.2 -> 33.4.3
Date: Thu, 20 Mar 2025 00:08:08 +0000
Message-ID: <391408.patch.8d908db20371@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/8d908db203711582b52ce8a93d089bbd0c5f2458
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v33.4.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v33.4.2...v33.4.3
- Fixes CVE-2025-0445
- Fixes CVE-2025-0995
- Fixes CVE-2025-0998

(cherry picked from commit 7f558c5490fddf0cfc144379b84d110befe3b150)
---
 pkgs/development/tools/electron/info.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index b64c368db254..e162e6ca1d06 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -47,10 +47,10 @@
             },
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-kxRsRaLOJhKUcLNsyQ+9sC6oxGO/aDIYJnH5DUx61TM=",
+                "hash": "sha256-/tGxWvyqwb0TWli2JkFDiyrqAm6DF5JHD7NfC1XTa8I=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v33.4.2"
+                "rev": "v33.4.3"
             },
             "src/media/cdm/api": {
                 "fetcher": "fetchFromGitiles",
