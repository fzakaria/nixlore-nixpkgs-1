From: "illfygli" <owl@u8.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] remove myself from maintainer-list.nix
Date: Tue, 25 Jun 2024 10:35:56 +0000
Message-ID: <322371.patch.d2bff2463331@nixpkgs.nixlore.dev>
In-Reply-To: <322371@nixpkgs.nixlore.dev>
References: <322371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322371/commits/d2bff2463331c2f6715ea14d89967304aa7cfb44
X-GitHub-Login: illfygli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c360cac04422..d3b55600f070 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1048,13 +1048,6 @@
     githubId = 169249;
     name = "Alex Brandt";
   };
-  alva = {
-    email = "alva@skogen.is";
-    github = "illfygli";
-    githubId = 42881386;
-    name = "Alva";
-    keys = [ { fingerprint = "B422 CFB1 C9EF 73F7 E1E2 698D F53E 3233 42F7 A6D3A"; } ];
-  };
   alxsimon = {
     email = "alexis.simon@normalesup.org";
     github = "alxsimon";
