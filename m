From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uv-build: switch homepage to reference docs
Date: Thu, 24 Apr 2025 12:26:56 +0000
Message-ID: <401431.patch.5807686d8fa4@nixpkgs.nixlore.dev>
In-Reply-To: <401431@nixpkgs.nixlore.dev>
References: <401431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401431/commits/5807686d8fa442f3ce9a2051b36ebd5139f39b06
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uv-build/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
index 851ce18c0f08..9f327097992d 100644
--- a/pkgs/development/python-modules/uv-build/default.nix
+++ b/pkgs/development/python-modules/uv-build/default.nix
@@ -37,7 +37,8 @@ buildPythonPackage {
 
   meta = {
     description = "A minimal build backend for uv";
-    inherit (pkgs.uv.meta) homepage changelog license;
+    homepage = "https://docs.astral.sh/uv/reference/settings/#build-backend";
+    inherit (pkgs.uv.meta) changelog license;
     maintainers = with lib.maintainers; [ bengsparks ];
   };
 }
