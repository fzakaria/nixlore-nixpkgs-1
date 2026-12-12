From: "Alexander Linder" <seine@eloque.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.timofurrer_desec: init at 0.6.4
Date: Sat, 12 Dec 2026 16:39:53 +0000
Message-ID: <601423.patch.e06d3fbc2ade@nixpkgs.nixlore.dev>
In-Reply-To: <601423@nixpkgs.nixlore.dev>
References: <601423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601423/commits/e06d3fbc2adeb28f20c08b66e7da58a1cc7020e0
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 4f2651c54aa8..ef2c010987ee 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -1380,6 +1380,15 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-8pva3cc8ur/Ojufevdn64dtTxt/Hi+QL928ZRVTIFC4="
   },
+  "timofurrer_desec": {
+    "hash": "sha256-ko04UMXGzholQhTQ4y/kKp0m+Y94TKPRxDSCZUcmllY=",
+    "homepage": "https://registry.terraform.io/providers/timofurrer/desec",
+    "owner": "timofurrer",
+    "repo": "terraform-provider-desec",
+    "rev": "v0.6.4",
+    "spdx": "MPL-2.0",
+    "vendorHash": "sha256-Qgm97rmsDVz7nxHSoJtUeUkKLBsuJtO8Bz1eNfDgpPw="
+  },
   "timohirt_hetznerdns": {
     "hash": "sha256-wmXZ6+5Ex3G2JUdw2is2VIo/X1X0V1Auw5KmYpGllug=",
     "homepage": "https://registry.terraform.io/providers/timohirt/hetznerdns",
