From: "QuarterHeaven" <liaotx2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfram-engine: add 14.0.0
Date: Thu, 23 May 2024 02:06:25 +0000
Message-ID: <313851.patch.12b9e8836578@nixpkgs.nixlore.dev>
In-Reply-To: <313851@nixpkgs.nixlore.dev>
References: <313851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313851/commits/12b9e8836578dbad20cf854ed39b6542f69ef4af
X-GitHub-Login: QuarterHeaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/wolfram-engine/l10ns.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/science/math/wolfram-engine/l10ns.nix b/pkgs/applications/science/math/wolfram-engine/l10ns.nix
index ae1886bae154..8c3e9c5cc239 100644
--- a/pkgs/applications/science/math/wolfram-engine/l10ns.nix
+++ b/pkgs/applications/science/math/wolfram-engine/l10ns.nix
@@ -7,6 +7,13 @@
 let allVersions = with lib; flip map
   # N.B. Versions in this list should be ordered from newest to oldest.
   [
+    {
+      version = "14.0.0";
+      lang = "en";
+      language = "English";
+      sha256 = "19e87e5dfa6a1b3f822a8f4ffb53aab1b5bd6f016607b2eb29c63a03406d2cda";
+      installer = "WolframEngine_14.0.0_LINUX.sh";
+    }
     {
       version = "13.3.0";
       lang = "en";
