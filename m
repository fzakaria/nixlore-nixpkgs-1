From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add comments asking to maintain alphabetical order
Date: Wed, 22 May 2024 16:45:15 +0000
Message-ID: <313730.patch.07489ceed15f@nixpkgs.nixlore.dev>
In-Reply-To: <313730@nixpkgs.nixlore.dev>
References: <313730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313730/commits/07489ceed15f424dd6b5e2e25782a7715dca2011
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 7d63dfe4b40b..484cc4a3b672 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -6,6 +6,8 @@ Support is planned until the end of December 2024, handing over to 24.11.
 
 In addition to numerous new and upgraded packages, this release has the following highlights:
 
+<!-- Please keep entries alphabetically sorted. -->
+
 - The default kernel package has been updated from 6.1 to 6.6. All supported kernels remain available.
 
 - For each supporting version of the Linux kernel, firmware blobs
@@ -51,6 +53,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 ## New Services {#sec-release-24.05-new-services}
 
+<!-- Please keep entries alphabetically sorted. -->
+
 - [Anki Sync Server](https://docs.ankiweb.net/sync-server.html), the official sync server built into recent versions of Anki. Available as [services.anki-sync-server](#opt-services.anki-sync-server.enable).
 The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been marked deprecated and will be dropped after 24.05 due to lack of maintenance of the anki-sync-server software.
 
