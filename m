From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: add 'treewide: migrate packages to pkgs/by-name, take 1'
Date: Sat, 09 Nov 2024 12:19:16 +0000
Message-ID: <354753.patch.44800d7c800e@nixpkgs.nixlore.dev>
In-Reply-To: <354753@nixpkgs.nixlore.dev>
References: <354753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354753/commits/44800d7c800edee93de523204192cb373381cd67
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 7778595da407..05ce9aec0135 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -203,3 +203,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # sqlc: format with nixfmt
 2bdec131b2bb2c8563f4556d741d34ccb77409e2
+
+# treewide: migrate packages to pkgs/by-name, take 1
+571c71e6f73af34a229414f51585738894211408
