From: "mcmah309" <dillonmcmahon79@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: Trailing whitespace
Date: Tue, 02 Jan 2024 08:36:46 +0000
Message-ID: <278230.patch.8451baefee32@nixpkgs.nixlore.dev>
In-Reply-To: <278230@nixpkgs.nixlore.dev>
References: <278230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278230/commits/8451baefee325a0e80a3f539c63b032af42f8595
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/conda/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/conda/default.nix b/pkgs/tools/package-management/conda/default.nix
index 6c346bc0e1f2..5638676838f7 100644
--- a/pkgs/tools/package-management/conda/default.nix
+++ b/pkgs/tools/package-management/conda/default.nix
@@ -78,7 +78,7 @@ in
       export LIBARCHIVE=${libarchive.lib}/lib/libarchive.so
       # Allows `conda activate` to work properly
       condaSh=${installationPath}/etc/profile.d/conda.sh
-      if [ ! -f $condaSh ]; then 
+      if [ ! -f $condaSh ]; then
         conda-install
       fi
       source $condaSh
