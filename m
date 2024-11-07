From: "Yovko Lambrev" <yovko@yovko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vendorHash for terraform.ccloud provider added
Date: Thu, 07 Nov 2024 17:05:24 +0000
Message-ID: <354274.patch.2ca7396c917e@nixpkgs.nixlore.dev>
In-Reply-To: <354274@nixpkgs.nixlore.dev>
References: <354274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354274/commits/2ca7396c917e83538a44af86842f4e76601390f2
X-GitHub-Login: yovko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/providers.json       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 2ee2681a5030..e7616f511744 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -213,7 +213,7 @@
     "repo": "terraform-provider-ccloud",
     "rev": "v1.6.6",
     "spdx": "MPL-2.0",
-    "vendorHash": null
+    "vendorHash": "sha256-uftDCqDU0HeDj7rjAevulsFCVFFQt3eg8vcFM9YJrow="
   },
   "checkly": {
     "hash": "sha256-4J7pwtlAa920RXF6ZoSoi03qA15NBzUlXQCZRErI2Co=",
