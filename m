From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] Added self to maintainers list
Date: Fri, 26 Apr 2024 21:49:06 +0000
Message-ID: <307074.patch.08fd6507895a@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/08fd6507895ac6e04ea017d9483ae7c72db2f6b4
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f91384cccb24..bc53d87818ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18173,6 +18173,11 @@
     githubId = 893474;
     name = "Stefan Wiehler";
   };
+  Sepero = {
+    email = "sepero111@gmx.com";
+    github = "Sepero";
+    githubId = 1575546;
+  };
   sephi = {
     name = "Sylvain Fankhauser";
     email = "sephi@fhtagn.top";
