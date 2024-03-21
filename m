From: "Elise Amber Katze" <git@katze.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add elise
Date: Thu, 21 Mar 2024 15:13:29 +0000
Message-ID: <297741.patch.d09469ccc768@nixpkgs.nixlore.dev>
In-Reply-To: <297741@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741/commits/d09469ccc768406b07eaa40a53ae37dbc4fe1aae
X-GitHub-Login: EliseZeroTwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ffc6768fea01..bf51f80df233 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5612,6 +5612,16 @@
     githubId = 5737945;
     name = "Elia Argentieri";
   };
+  elise = {
+      name = "Elise Amber Katze";
+      email = "nix@katze.sh";
+      matrix = "@elise:katze.sh";
+      github = "EliseZeroTwo";
+      githubId = 42453798;
+      keys = [{
+        fingerprint = "2E09 8C8A BC51 9D6A E4B1  BB1E FA8F 56FF FE6E 8B3E";
+      }];
+    };
   elisesouche = {
     email = "elise@souche.one";
     github = "elisesouche";
