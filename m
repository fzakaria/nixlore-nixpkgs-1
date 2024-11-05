From: "Mathieu St-Louis" <matfino+gh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cfn-nag: added mathstlouis to maintainers
Date: Tue, 05 Nov 2024 00:14:40 +0000
Message-ID: <353735.patch.9642cf41060a@nixpkgs.nixlore.dev>
In-Reply-To: <353735@nixpkgs.nixlore.dev>
References: <353735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353735/commits/9642cf41060a8fef6a8ed61adf9600accbe1da0c
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfn-nag/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cf/cfn-nag/package.nix b/pkgs/by-name/cf/cfn-nag/package.nix
index 624d968ad46a..71c198c9a9b7 100644
--- a/pkgs/by-name/cf/cfn-nag/package.nix
+++ b/pkgs/by-name/cf/cfn-nag/package.nix
@@ -19,7 +19,10 @@ bundlerEnv {
     homepage = "https://github.com/stelligent/cfn_nag";
     mainProgram = "cfn_nag";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ momeemt ];
+    maintainers = with lib.maintainers; [
+      momeemt
+      mathstlouis
+    ];
     platforms = lib.platforms.unix;
   };
 }
