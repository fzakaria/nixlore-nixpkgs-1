From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/licenses.nix: remove outdated comment
Date: Wed, 02 Oct 2024 00:46:56 +0000
Message-ID: <345813.patch.257993f3f487@nixpkgs.nixlore.dev>
In-Reply-To: <345813@nixpkgs.nixlore.dev>
References: <345813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345813/commits/257993f3f487b69a9aeff8870bb63c0359481c45
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ae8c924ca2dd..92b1b2966ecc 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -889,7 +889,7 @@ lib.mapAttrs mkLicense ({
     spdxId = "MIT";
     fullName = "MIT License";
   };
-  # https://spdx.org/licenses/MIT-feh.html
+
   mit-feh = {
     spdxId = "MIT-feh";
     fullName = "feh License";
