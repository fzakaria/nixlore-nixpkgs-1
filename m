From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qogir-kde: 0-unstable-2024-10-30 -> 0-unstable-2024-12-21
Date: Sat, 21 Dec 2024 17:16:41 +0000
Message-ID: <367163.patch.64bfcb538bf3@nixpkgs.nixlore.dev>
In-Reply-To: <367163@nixpkgs.nixlore.dev>
References: <367163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367163/commits/64bfcb538bf3287ba337377a5c189a32897778f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/qogir-kde/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/qogir-kde/default.nix b/pkgs/data/themes/qogir-kde/default.nix
index 235f4cc3cd45..a80feee8e2f2 100644
--- a/pkgs/data/themes/qogir-kde/default.nix
+++ b/pkgs/data/themes/qogir-kde/default.nix
@@ -28,13 +28,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "qogir-kde";
-  version = "0-unstable-2024-10-30";
+  version = "0-unstable-2024-12-21";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = pname;
-    rev = "f2fdab049c403a356a79c9c3b9d45ec4357c1649";
-    hash = "sha256-6Hl2ozxqufin0fe33HZVuofk61E8Vggyk8/XX2R+2H0=";
+    rev = "31e7bbf94e905ef40d262d2bc6063156df252470";
+    hash = "sha256-zgXwYmpD31vs2Gyg21m0MdOkwqzSn6V21Kva+nvNeVI=";
   };
 
   postPatch = ''
