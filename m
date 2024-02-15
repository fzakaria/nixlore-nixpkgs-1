From: "Ryze312" <50497128+ryze312@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: add ryze
Date: Thu, 15 Feb 2024 07:22:42 +0000
Message-ID: <288973.patch.f5e9743d1df5@nixpkgs.nixlore.dev>
In-Reply-To: <288973@nixpkgs.nixlore.dev>
References: <288973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288973/commits/f5e9743d1df5428de01bc4e7cdc3c03b04f37caa
X-GitHub-Login: ryze312
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 116fc5dbab22..40a19f1a8208 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16827,6 +16827,14 @@
       fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB";
     }];
   };
+  ryze = {
+    name = "Ryze";
+    github = "ryze312";
+    githubId = 50497128;
+    keys = [{
+      fingerprint = "73D5 BFF5 0AD7 F3C1 AF1A  AC24 9B29 6C5C EAEA AAC1";
+    }];
+  };
   rzetterberg = {
     email = "richard.zetterberg@gmail.com";
     github = "rzetterberg";
