From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/36] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Mon, 17 Mar 2025 13:58:12 +0000
Message-ID: <390678.patch.a722fde051fc@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/a722fde051fc0ffd6e4996633398487d83cee372
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1d3eb467691..82d089c3cd41 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24097,6 +24097,7 @@
     email = "trollmii@outlook.de";
     github = "TrollMii";
     githubId = 140972023;
+    name = "Titus E."
   };
   tropf = {
     name = "tropf";
