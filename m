From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainer-list: hint for future committers
Date: Sat, 09 Dec 2023 14:34:21 +0000
Message-ID: <273146.patch.68c92d115a34@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146/commits/68c92d115a3466b56e0558593ece78489d81d859
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6bdcabaa99d7..ccd8c04bb473 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6739,6 +6739,10 @@
   gm6k = {
     email = "nix@quidecco.pl";
     name = "Isidor Zeuner";
+    /*
+this record is complete as per the documentation:
+https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L7
+    */
   };
   gmemstr = {
     email = "git@gmem.ca";
