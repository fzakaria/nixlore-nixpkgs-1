From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.nptyping: add pandapip1 to maintainers
Date: Tue, 21 Jan 2025 21:39:36 +0000
Message-ID: <375646.patch.d96772aef03e@nixpkgs.nixlore.dev>
In-Reply-To: <375646@nixpkgs.nixlore.dev>
References: <375646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375646/commits/d96772aef03e01676fc8779719b05807e809def2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nptyping/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
index 73faa7df13d5..d09c3daf59af 100644
--- a/pkgs/development/python-modules/nptyping/default.nix
+++ b/pkgs/development/python-modules/nptyping/default.nix
@@ -68,6 +68,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/ramonhagenaars/nptyping";
     changelog = "https://github.com/ramonhagenaars/nptyping/blob/v${version}/HISTORY.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    maintainers = with maintainers; [
+      bcdarwin
+      pandapip1
+    ];
   };
 }
