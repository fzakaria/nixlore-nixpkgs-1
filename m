From: "Petr Kozorezov" <petr.kozorezov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add petrkozorezov
Date: Sun, 20 Oct 2024 10:14:22 +0000
Message-ID: <349989.patch.315e3f3e88fb@nixpkgs.nixlore.dev>
In-Reply-To: <349989@nixpkgs.nixlore.dev>
References: <349989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349989/commits/315e3f3e88fbc7bb553728dc8716d5b5c85a7abb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b00742f5fb462caac9f3768dc157f78df8dca3b2)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9f1afe8ac036..de8cbcda68fc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15336,6 +15336,13 @@
     githubId = 28323;
     name = "Peter Simons";
   };
+  petrkozorezov = {
+    email = "petr.kozorezov@gmail.com";
+    github = "petrkozorezov";
+    githubId = 645017;
+    name = "Petr Kozorezov";
+    keys = [ { fingerprint = "7F1A 353D 3D6D 9CEF 63A9  B5C6 699F 32D5 9999 7C90"; } ];
+  };
   petrosagg = {
     email = "petrosagg@gmail.com";
     github = "petrosagg";
