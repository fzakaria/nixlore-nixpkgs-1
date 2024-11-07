From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc/rl-2411: note VirtualBox demo appliance removal
Date: Thu, 07 Nov 2024 17:50:01 +0000
Message-ID: <354282.patch.b28c1ff24834@nixpkgs.nixlore.dev>
In-Reply-To: <354282@nixpkgs.nixlore.dev>
References: <354282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354282/commits/b28c1ff248348ccaec5bf84025ae5c600b331b35
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 73ccad6714df..d75a03e41ab9 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -218,6 +218,9 @@
 
 - `androidenv.androidPkgs_9_0` has been removed. It is replaced with `androidenv.androidPkgs` for a more complete Android SDK, including support for Android 9 and later.
 
+- The VirtualBox demo installer appliance has been removed.
+  Please use the standard installer ISOs instead.
+
 - `grafana` has been updated to version 11.1. This version doesn't support setting `http_addr` to a hostname anymore, an IP address is expected.
 
 - `deno` has been updated to Deno 2, which has breaking changes.
