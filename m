From: "LordGrimmauld" <soeren@benjos.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add grimmauld
Date: Tue, 26 Mar 2024 19:33:08 +0000
Message-ID: <299286.patch.df15627b8016@nixpkgs.nixlore.dev>
In-Reply-To: <299286@nixpkgs.nixlore.dev>
References: <299286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299286/commits/df15627b8016765e6c34d8908619f0c7b5705287
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 367d5bb22aa9..94c9e9c06f3c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7459,6 +7459,13 @@
     githubId = 201997;
     name = "Eric Seidel";
   };
+  grimmauld = {
+    name = "Sören Bender";
+    email = "soeren@benjos.de";
+    github = "LordGrimmauld";
+    githubId = 49513131;
+    matrix = "@grimmauld:grimmauld.de";
+  };
   grindhold = {
     name = "grindhold";
     email = "grindhold+nix@skarphed.org";
