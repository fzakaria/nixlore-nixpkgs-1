From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] .git-blame-ignore-revs: add 'sqlc: format with nixfmt'
Date: Mon, 28 Oct 2024 02:20:24 +0000
Message-ID: <351796.patch.62ceaa97b254@nixpkgs.nixlore.dev>
In-Reply-To: <351796@nixpkgs.nixlore.dev>
References: <351796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351796/commits/62ceaa97b254728326902fab167bc5b3a90a7d24
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 776f5596fea8..7778595da407 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -200,3 +200,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 4cec81a9959ce612b653860dcca53101a36f328a
 # Final commit that does the formatting
 88b285c01d84de82c0b2b052fd28eaf6709c2d26
+
+# sqlc: format with nixfmt
+2bdec131b2bb2c8563f4556d741d34ccb77409e2
