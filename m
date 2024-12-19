From: "Natsu Kagami" <nki@nkagami.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: update natsukagami
Date: Thu, 19 Dec 2024 02:11:22 +0000
Message-ID: <366402.patch.d1b58d0d9264@nixpkgs.nixlore.dev>
In-Reply-To: <366402@nixpkgs.nixlore.dev>
References: <366402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366402/commits/d1b58d0d9264d6de88e3c09857229c924af5e3b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With email matching GPG key, and other info

(cherry picked from commit 11b62e658f142fa4ef15696226e01d2feb02095c)
---
 maintainers/maintainer-list.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 959c4570f13b..68ca8efa98fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15355,10 +15355,11 @@
     name = "Nathan Yong";
   };
   natsukagami = {
-    email = "natsukagami@gmail.com";
+    name = "Natsu Kagami";
+    email = "nki@nkagami.me";
+    matrix = "@nki:m.nkagami.me";
     github = "natsukagami";
     githubId = 9061737;
-    name = "Natsu Kagami";
     keys = [ { fingerprint = "5581 26DC 886F E14D 501D  B0F2 D6AD 7B57 A992 460C"; } ];
   };
   natsukium = {
