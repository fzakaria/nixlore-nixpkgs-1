From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bpftop: add myself as maintainer
Date: Tue, 27 Feb 2024 19:58:19 +0000
Message-ID: <291911.patch.d1038f6b2087@nixpkgs.nixlore.dev>
In-Reply-To: <291911@nixpkgs.nixlore.dev>
References: <291911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291911/commits/d1038f6b208784184ac3192059c8f63bdae25344
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
index 54397ea06e97..cd6d9e605a37 100644
--- a/pkgs/by-name/bp/bpftop/package.nix
+++ b/pkgs/by-name/bp/bpftop/package.nix
@@ -34,7 +34,10 @@ rustPlatform.buildRustPackage rec {
     description = "A dynamic real-time view of running eBPF programs";
     homepage = "https://github.com/Netflix/bpftop";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mfrw ];
+    maintainers = with lib.maintainers; [
+      _0x4A6F
+      mfrw
+    ];
     mainProgram = "bpftop";
   };
 }
