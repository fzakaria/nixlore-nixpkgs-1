From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xivlauncher: add release notes for release 25.05
Date: Mon, 07 Apr 2025 12:22:06 +0000
Message-ID: <396815.patch.7703eb2333ed@nixpkgs.nixlore.dev>
In-Reply-To: <396815@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815/commits/7703eb2333eda3db25b2bb06150c58cd6f7c56a9
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 6a6a797269c6..92460f4654ef 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -326,6 +326,8 @@
 
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
 
+- `xivlauncher` is now available as a module that can be enabled with `programs.xivlauncher.enable`. This will enable GameMode support within XIVLauncher if GameMode is enabled system-wide.
+
 ### NexusMods.App upgraded {#sec-nixpkgs-release-25.05-incompatibilities-nexusmods-app-upgraded}
 
 - `nexusmods-app` has been upgraded from version 0.6.3 to 0.8.3.
