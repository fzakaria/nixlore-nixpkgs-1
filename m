From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add pks
Date: Sat, 21 Oct 2023 10:57:11 +0000
Message-ID: <262510.patch.15d241a40ad8@nixpkgs.nixlore.dev>
In-Reply-To: <262510@nixpkgs.nixlore.dev>
References: <262510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262510/commits/15d241a40ad8ca2f775cf2dc2791dbcf3c1f4338
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 855357675a8d..82720afe2e05 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13916,6 +13916,12 @@
     githubId = 610615;
     name = "Chih-Mao Chen";
   };
+  pks = {
+    email = "ps@pks.im";
+    github = "pks-t";
+    githubId = 4056630;
+    name = "Patrick Steinhardt";
+  };
   plabadens = {
     name = "Pierre Labadens";
     email = "labadens.pierre+nixpkgs@gmail.com";
