From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add msgilligan
Date: Wed, 02 Jul 2025 19:23:38 +0000
Message-ID: <421885.patch.5d75e9723bb5@nixpkgs.nixlore.dev>
In-Reply-To: <421885@nixpkgs.nixlore.dev>
References: <421885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421885/commits/5d75e9723bb5d7a5af8f58be3f623864212949b4
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0948ed79fad0..9cd46db4204e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17054,6 +17054,13 @@
     githubId = 30654959;
     name = "Michele Sciabarra";
   };
+  msgilligan = {
+    email = "sean@msgilligan.com";
+    github = "msgilligan";
+    githubId = 61612;
+    name = "Sean Gilligan";
+    keys = [ { fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A"; } ];
+  };
   msiedlarek = {
     email = "mikolaj@siedlarek.pl";
     github = "msiedlarek";
