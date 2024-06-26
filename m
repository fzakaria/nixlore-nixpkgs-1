From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] lib/licenses.nix: remove outdated comment
Date: Wed, 26 Jun 2024 00:28:11 +0000
Message-ID: <322521.patch.a9c004214317@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521/commits/a9c004214317f3c54aca92d626e9191e115c27a7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index a6f261b7a089..73d51f57534d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -843,13 +843,11 @@ in mkLicense lset) ({
     url = "https://opensource.org/licenses/MirOS";
   };
 
-  # spdx.org does not (yet) differentiate between the X11 and Expat versions
-  # for details see https://en.wikipedia.org/wiki/MIT_License#Various_versions
   mit = {
     spdxId = "MIT";
     fullName = "MIT License";
   };
-  # https://spdx.org/licenses/MIT-feh.html
+
   mit-feh = {
     spdxId = "MIT-feh";
     fullName = "feh License";
