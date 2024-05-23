From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Remove comments suggesting random item placement
Date: Thu, 23 May 2024 04:05:29 +0000
Message-ID: <313858.patch.4c66bacc05e9@nixpkgs.nixlore.dev>
In-Reply-To: <313858@nixpkgs.nixlore.dev>
References: <313858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313858/commits/4c66bacc05e9d379311e57165a77984961051782
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4e51402e0f3b65f6ea663920ec9ea1c75ae1e00)
---
 nixos/doc/manual/release-notes/rl-2405.section.md | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index d06f413897e8..7d63dfe4b40b 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -6,8 +6,6 @@ Support is planned until the end of December 2024, handing over to 24.11.
 
 In addition to numerous new and upgraded packages, this release has the following highlights:
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
-
 - The default kernel package has been updated from 6.1 to 6.6. All supported kernels remain available.
 
 - For each supporting version of the Linux kernel, firmware blobs
@@ -53,8 +51,6 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 ## New Services {#sec-release-24.05-new-services}
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
-
 - [Anki Sync Server](https://docs.ankiweb.net/sync-server.html), the official sync server built into recent versions of Anki. Available as [services.anki-sync-server](#opt-services.anki-sync-server.enable).
 The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been marked deprecated and will be dropped after 24.05 due to lack of maintenance of the anki-sync-server software.
 
