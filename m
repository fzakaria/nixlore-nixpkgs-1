From: "Meliketoaste" <emilnord77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Added metadata
Date: Sat, 10 Feb 2024 18:41:36 +0000
Message-ID: <287838.patch.b04a9a59a517@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/b04a9a59a517e92229a1f70dc6f59d453c3a0b44
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sesh/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/misc/sesh/default.nix b/pkgs/tools/misc/sesh/default.nix
index 107c467588cd..86d42d4a68b5 100644
--- a/pkgs/tools/misc/sesh/default.nix
+++ b/pkgs/tools/misc/sesh/default.nix
@@ -13,4 +13,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
 
+  meta = with lib; {
+    description = "Smart session manager for the terminal.";
+    homepage = "https://github.com/joshmedeski/sesh";
+    license = licenses.mit;
+    maintainers = with maintainers;
+      [ Meliketoaste ];
+  };
+
 }
