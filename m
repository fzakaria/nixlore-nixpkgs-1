From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.lomiri.ayatana-indicators: Adjust to added transfer indicator
Date: Thu, 20 Feb 2025 22:36:31 +0000
Message-ID: <383771.patch.25f786d8f9f5@nixpkgs.nixlore.dev>
In-Reply-To: <383771@nixpkgs.nixlore.dev>
References: <383771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383771/commits/25f786d8f9f540a0ac0d12e50f57a5511a843e01
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 42d882fd1454..4f0fd8523987 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -807,9 +807,10 @@ in
     # messages normally has no contents
     ({
       name = "display";
-      left = 6;
+      left = 7;
       ocr = [ "Lock" ];
     })
+    # transfer normally has no contents
     ({
       name = "bluetooth";
       left = 5;
