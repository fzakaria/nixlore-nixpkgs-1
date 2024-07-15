From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] nixos/doc/rl-2411: `budgie` and `budgiePlugins` have been removed
Date: Mon, 15 Jul 2024 15:38:16 +0000
Message-ID: <327402.patch.1b26960b0561@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/1b26960b0561305bac2a3a604f651153a0c591ff
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 30be270e8ca1..7e1127ba6cb1 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -85,6 +85,10 @@
   Processes also now run as a dynamically allocated user by default instead of
   root.
 
+- The `budgie` and `budgiePlugins` scope have been removed and their packages
+  moved into the top level scope (i.e., `budgie.budgie-desktop` is now
+  `budgie-desktop`)
+
 - `services.cgit` now runs as the cgit user by default instead of root.
   This change requires granting access to the repositories to this user or
   setting the appropriate one through `services.cgit.some-instance.user`.
