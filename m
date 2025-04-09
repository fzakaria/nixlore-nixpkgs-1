From: "croots" <38054423+croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Drop email from croots
Date: Wed, 09 Apr 2025 23:58:16 +0000
Message-ID: <397531.patch.90b7611d384c@nixpkgs.nixlore.dev>
In-Reply-To: <397531@nixpkgs.nixlore.dev>
References: <397531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397531/commits/90b7611d384c5462642852bae03b00ac75c856a5
X-GitHub-Login: croots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f1304b6a65f2..a5b59af975b8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5065,7 +5065,6 @@
   };
   croots = {
     name = "Cameron Roots";
-    email = "38054423+croots@users.noreply.github.com";
     github = "croots";
     githubId = 38054423;
     keys = [ { fingerprint = "8496 ECF3 0961 115C A6DE 919F A01D C430 0605 1618"; } ];
