From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add heywoodlh
Date: Wed, 14 Aug 2024 18:17:16 +0000
Message-ID: <334684.patch.8e35d1e6f772@nixpkgs.nixlore.dev>
In-Reply-To: <334684@nixpkgs.nixlore.dev>
References: <334684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334684/commits/8e35d1e6f772b2eb2b4cb4953e2504492499dbc4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79ef2c9b0b94ea9baa26a953fed9299a4b479c76)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3a712d191b42..31e88db700a8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7909,6 +7909,12 @@
     name = "Nova Witterick";
     keys = [ { fingerprint = "4304 6B43 8D83 078E 3DF7  10D6 DEB0 E15C 6D2A 5A7C"; } ];
   };
+  heywoodlh = {
+    email = "nixpkgs@heywoodlh.io";
+    github = "heywoodlh";
+    githubId = 18178614;
+    name = "Spencer Heywood";
+  };
   hh = {
     email = "hh@m-labs.hk";
     github = "HarryMakes";
