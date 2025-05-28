From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] nixos/nufetch: init module: added reference to 25.11 manual
Date: Wed, 28 May 2025 15:48:46 +0000
Message-ID: <411780.patch.c4b44de1794b@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/c4b44de1794be5d053009351e9308b34067e1697
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new addition of nixos module to the appropriate section of the
25.11 manual :)
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 21994daff24e..d7efbc2dc697 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -14,6 +14,8 @@
 
 - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
 
+- [nufetch](https://github.com/gignsky/nufetch), a nix extensible version of [neofetch](https://github.com/dylanaraps/neofetch) that allows configuration of neofetch to be handled system-wide as [programs.nufetch](#opt-programs.nufetch.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
