From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] js8call: add sarcasticadmin as maintainer
Date: Sun, 06 Jul 2025 17:30:25 +0000
Message-ID: <422981.patch.4693d31ff12c@nixpkgs.nixlore.dev>
In-Reply-To: <422981@nixpkgs.nixlore.dev>
References: <422981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422981/commits/4693d31ff12c423e66f52eb10073e2eee6056600
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/js8call/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
index 413b2d1193ec..6b3a2ee76d7f 100644
--- a/pkgs/applications/radio/js8call/default.nix
+++ b/pkgs/applications/radio/js8call/default.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://js8call.com/";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ melling ];
+    maintainers = with maintainers; [
+      melling
+      sarcasticadmin
+    ];
   };
 })
