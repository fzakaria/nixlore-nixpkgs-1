From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibm-plex: add sans-sc family
Date: Tue, 03 Dec 2024 14:56:46 +0000
Message-ID: <361469.patch.8df16a12a622@nixpkgs.nixlore.dev>
In-Reply-To: <361469@nixpkgs.nixlore.dev>
References: <361469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361469/commits/8df16a12a622bcf3aecd876b8e257bf217db261b
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibm-plex/hashes.nix | 1 +
 pkgs/by-name/ib/ibm-plex/update.sh  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ib/ibm-plex/hashes.nix b/pkgs/by-name/ib/ibm-plex/hashes.nix
index d22fdab47244..87997ed6362f 100644
--- a/pkgs/by-name/ib/ibm-plex/hashes.nix
+++ b/pkgs/by-name/ib/ibm-plex/hashes.nix
@@ -6,6 +6,7 @@
   "sans-devanagari" = "sha256-K57OVqcH5r9tZx8NFEoz1P3xpUooqpF7xxJzNmnObwE=";
   "sans-thai" = "sha256-JZVbvZdj+IfBthiqivOXHrvAUe392M9ECGsiJkm0saE=";
   "sans-thai-looped" = "sha256-cry/Ctwt1bsrdbvWkJIYWLjsvV6a1lLFsT85znqERnw=";
+  "sans-sc" = "sha256-Q3cEVlR/UkNZaGIhNMIdojId6fHmAsZdLwMsKq1zLRY=";
   "sans-tc" = "sha256-kZvzSK6fEjfVMR4kxC4lxtD7GskqvJZx8BBJVT4T9MU=";
   "sans-kr" = "sha256-FsHxMvLlI4yylgG96DOZIdW2DYpk7I+c5QgkVIkNZIE=";
   "sans-jp" = "sha256-hUl/SSkN6q3pDTtrY2mJepw3ljhhLJskGbxfsTl9TuI=";
diff --git a/pkgs/by-name/ib/ibm-plex/update.sh b/pkgs/by-name/ib/ibm-plex/update.sh
index e974a306b50d..dd91a5521e9d 100755
--- a/pkgs/by-name/ib/ibm-plex/update.sh
+++ b/pkgs/by-name/ib/ibm-plex/update.sh
@@ -11,6 +11,7 @@ families=(
     "sans-devanagari"
     "sans-thai"
     "sans-thai-looped"
+    "sans-sc"
     "sans-tc"
     "sans-kr"
     "sans-jp"
