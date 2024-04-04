From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add hmac
Date: Thu, 04 Apr 2024 16:37:42 +0000
Message-ID: <301593.patch.d6d7ed64850c@nixpkgs.nixlore.dev>
In-Reply-To: <301593@nixpkgs.nixlore.dev>
References: <301593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301593/commits/d6d7ed64850ce1afd8b518f46dcae41de5407d7d
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e760f9a9d006..a482206d9765 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8011,6 +8011,11 @@
     githubId = 6074754;
     name = "Hlodver Sigurdsson";
   };
+  hmac = {
+    github = "hmac";
+    githubId = 237543;
+    name = "Harry Maclean";
+  };
   hmajid2301 = {
     name = "Haseeb Majid";
     email = "hello@haseebmajid.dev";
