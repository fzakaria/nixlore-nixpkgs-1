From: "Julius Kreutz" <julius@kreutz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add juliuskreutz
Date: Wed, 11 Dec 2024 06:39:01 +0000
Message-ID: <364133.patch.0605c2fc84c6@nixpkgs.nixlore.dev>
In-Reply-To: <364133@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133/commits/0605c2fc84c68a9cce8099da19b4d54ed4c443f4
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 12819314ff2a..7a75014a2364 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12999,6 +12999,13 @@
     github = "JuliusFreudenberger";
     githubId = 13383409;
   };
+  juliuskreutz = {
+    name = "Julius Kreutz";
+    email = "julius@kreutz.dev";
+    github = "juliuskreutz";
+    githubId = 47820349;
+    keys = [ { fingerprint = "EBE7 5BC0 5820 6BC9 F440  895F F7D6 E464 4ACD 05A4"; } ];
+  };
   juliusrickert = {
     email = "nixpkgs@juliusrickert.de";
     github = "juliusrickert";
