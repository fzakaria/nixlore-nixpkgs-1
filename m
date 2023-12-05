From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainer-list: fix gm6k/zeuner data
Date: Tue, 05 Dec 2023 06:05:40 +0000
Message-ID: <272199.patch.3429e794dad2@nixpkgs.nixlore.dev>
In-Reply-To: <272199@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199/commits/3429e794dad2af887b3905b19c89f854fdad8053
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

github/githubId was missing.
---
 maintainers/maintainer-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 445aed56fe88..ba1c2182b49b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6715,6 +6715,8 @@
   };
   gm6k = {
     email = "nix@quidecco.pl";
+    github = "zeuner";
+    githubId = 2545850;
     name = "Isidor Zeuner";
   };
   gmemstr = {
