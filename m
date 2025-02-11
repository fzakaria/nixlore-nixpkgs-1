From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] reposilitePlugins: Fix eval
Date: Tue, 11 Feb 2025 08:52:18 +0000
Message-ID: <381109.patch.979f74ea3388@nixpkgs.nixlore.dev>
In-Reply-To: <381109@nixpkgs.nixlore.dev>
References: <381109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381109/commits/979f74ea338896ddab92bba19871248a9168e80a
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0cbf19a316ff50e54fc1a84b09da96207755d204)
---
 pkgs/by-name/re/reposilite/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
index 28ecae2264f4..3d80d92673ee 100644
--- a/pkgs/by-name/re/reposilite/plugins.nix
+++ b/pkgs/by-name/re/reposilite/plugins.nix
@@ -3,7 +3,7 @@
   makeScopeWithSplicing',
 }:
 makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope;
+  otherSplices = generateSplicesForMkScope "reposilitePlugins";
   f =
     self:
     {
