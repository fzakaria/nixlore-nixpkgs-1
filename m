From: "blinry" <mail@blinry.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add blinry to maintainers
Date: Tue, 28 Nov 2023 08:01:51 +0000
Message-ID: <270583.patch.3621446cc036@nixpkgs.nixlore.dev>
In-Reply-To: <270583@nixpkgs.nixlore.dev>
References: <270583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270583/commits/3621446cc036cca6a2107453a93e68401a9d26eb
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 141a79b38442..b26a7026c1ab 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2444,6 +2444,12 @@
     githubId = 5700358;
     name = "Thomas Blank";
   };
+  blinry = {
+    name = "blinry";
+    email = "mail@blinry.org";
+    github = "blinry";
+    githubId = 81277;
+  };
   blitz = {
     email = "js@alien8.de";
     matrix = "@js:ukvly.org";
