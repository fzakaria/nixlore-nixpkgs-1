From: "Brian Porumb" <brian.porumb@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add br337
Date: Mon, 18 Dec 2023 17:03:49 +0000
Message-ID: <275224.patch.d5f7b82092e2@nixpkgs.nixlore.dev>
In-Reply-To: <275224@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224/commits/d5f7b82092e276e67ca756a2df9e80fc9cb9ace2
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed attribute order in maintainers list
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 43c7e681e6a8..7986e81954ca 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2615,6 +2615,12 @@
       fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8";
     }];
   };
+  br337 = {
+    email = "brian.porumb@proton.me";
+    github = "br337";
+    githubId = 49288125;
+    name = "Brian Porumb";
+  };
   bradediger = {
     email = "brad@bradediger.com";
     github = "bradediger";
