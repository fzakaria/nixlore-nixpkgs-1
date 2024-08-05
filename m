From: "Sena" <contact@sena.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: update jn-sena
Date: Mon, 05 Aug 2024 19:20:23 +0000
Message-ID: <332543.patch.995442dc1700@nixpkgs.nixlore.dev>
In-Reply-To: <332543@nixpkgs.nixlore.dev>
References: <332543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332543/commits/995442dc1700f48cd67cb7657da851f227aeb3e5
X-GitHub-Login: jn-sena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ea5c577b3a6d..764c5ee5492b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11548,10 +11548,12 @@
     name = "Joël Miramon";
   };
   jn-sena = {
-    email = "jn-sena@proton.me";
+    email = "contact@sena.pink";
+    matrix = "@sena:tchncs.de";
     github = "jn-sena";
     githubId = 45771313;
     name = "Sena";
+    keys = [ { fingerprint = "41DE CBC3 93E7 DB28 759F 6245 D014 7D14 A6B4 F0C5"; } ];
   };
   jnsgruk = {
     email = "jon@sgrs.uk";
