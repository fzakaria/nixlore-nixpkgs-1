From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] .git-blame-ignore-revs: add 2538d58436b8d0b56d29780aeebf4bf720ddb9ea
Date: Fri, 29 Nov 2024 08:45:54 +0000
Message-ID: <360077.patch.acf1b4900e58@nixpkgs.nixlore.dev>
In-Reply-To: <360077@nixpkgs.nixlore.dev>
References: <360077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360077/commits/acf1b4900e58af3b914fc491e7e62a1dfffca5a1
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 05ce9aec0135..86415c860b42 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -204,5 +204,8 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 # sqlc: format with nixfmt
 2bdec131b2bb2c8563f4556d741d34ccb77409e2
 
+# ant: format with nixfmt-rfc-style
+2538d58436b8d0b56d29780aeebf4bf720ddb9ea
+
 # treewide: migrate packages to pkgs/by-name, take 1
 571c71e6f73af34a229414f51585738894211408
