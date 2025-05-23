From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.RustExtraction:_0.1.0_=E2=86=92_0.1.1?=
Date: Fri, 23 May 2025 09:31:36 +0000
Message-ID: <410092.patch.831b15dab3c5@nixpkgs.nixlore.dev>
In-Reply-To: <410092@nixpkgs.nixlore.dev>
References: <410092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410092/commits/831b15dab3c5e1b2884139264582e1ec5e02c688
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/RustExtraction/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/coq-modules/RustExtraction/default.nix b/pkgs/development/coq-modules/RustExtraction/default.nix
index d9a51b0eefa9..6f2171bf0875 100644
--- a/pkgs/development/coq-modules/RustExtraction/default.nix
+++ b/pkgs/development/coq-modules/RustExtraction/default.nix
@@ -30,10 +30,18 @@ mkCoqDerivation {
           ];
           out = "0.1.0";
         }
+        {
+          cases = [
+            (range "8.20" "9.0")
+            (range "1.3.2" "1.3.4")
+          ];
+          out = "0.1.1";
+        }
       ]
       null;
 
   release."0.1.0".sha256 = "+Of/DP2Vjsa7ASKswjlvqqhcmDhC9WrozridedNZQkY=";
+  release."0.1.1".sha256 = "CPZ5J9knJ1aYoQ7RQN8YFSpxqJXjgQaxIA4F8G6X4tM=";
 
   releaseRev = v: "v${v}";
 
