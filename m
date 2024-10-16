From: "Ben Mayer" <info@leocodes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cog: add missing meta attributes
Date: Wed, 16 Oct 2024 21:36:37 +0000
Message-ID: <349145.patch.46be6039f5e2@nixpkgs.nixlore.dev>
In-Reply-To: <349145@nixpkgs.nixlore.dev>
References: <349145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349145/commits/46be6039f5e225645f1aedd39806ea05f88a22ff
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/web/cog/default.nix b/pkgs/development/web/cog/default.nix
index 7de90857c06e..35194301772b 100644
--- a/pkgs/development/web/cog/default.nix
+++ b/pkgs/development/web/cog/default.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Small single “window” launcher for the WebKit WPE port";
+    homepage = "https://github.com/Igalia/cog";
+    mainProgram = "cog";
     license = licenses.mit;
     maintainers = [ maintainers.matthewbauer ];
     platforms = platforms.linux;
