From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] foundationdb: pin boost to 1.86
Date: Thu, 23 Jan 2025 21:30:13 +0000
Message-ID: <376230.patch.85b9918b1744@nixpkgs.nixlore.dev>
In-Reply-To: <376230@nixpkgs.nixlore.dev>
References: <376230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376230/commits/85b9918b17445dff3077f47732a1201685e7b444
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 5a48c9337243..3d350075cd0a 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -11,7 +11,7 @@
   openjdk,
   mono,
   openssl,
-  boost,
+  boost186,
   pkg-config,
   msgpack-cxx,
   toml11,
@@ -26,7 +26,7 @@ in
   foundationdb73 = cmakeBuild {
     version = "7.3.42";
     hash = "sha256-jQcm+HLai5da2pZZ7iLdN6fpQZxf5+/kkfv9OSXQ57c=";
-    inherit boost;
+    boost = boost186;
     ssl = openssl;
 
     patches = [
