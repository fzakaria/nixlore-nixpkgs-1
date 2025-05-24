From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime4-dev: 4196 -> 4199
Date: Sat, 24 May 2025 07:36:39 +0000
Message-ID: <410435.patch.9ccbac1b5019@nixpkgs.nixlore.dev>
In-Reply-To: <410435@nixpkgs.nixlore.dev>
References: <410435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410435/commits/9ccbac1b5019de0f0796cff377a190b98a591d53
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/4/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index cc602aee5516..6e2a275f9e36 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -11,9 +11,9 @@ in
   } { };
 
   sublime4-dev = common {
-    buildVersion = "4196";
+    buildVersion = "4199";
     dev = true;
-    x64sha256 = "lsvPDqN9YkhDl/4LjLoHkV+Po9lTJpS498awzMMCh3c=";
-    aarch64sha256 = "Bwy69jCKkj8AT8WeMXJ3C+yUk+PArHETyp1ZvMXjR5A=";
+    x64sha256 = "Nrhwv+ox/SW21c8wZtuX9mzHQ+o9ghsI50dU2kDvCX0=";
+    aarch64sha256 = "3vCXj53f2Qlt/Ab3hNNng+Y4Ch85Dp0G8srTVBtd6zU=";
   } { };
 }
