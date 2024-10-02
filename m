From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] .git-blame-ignore-revs: add percona reformatting
Date: Wed, 02 Oct 2024 23:16:32 +0000
Message-ID: <346027.patch.16a8db078642@nixpkgs.nixlore.dev>
In-Reply-To: <346027@nixpkgs.nixlore.dev>
References: <346027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346027/commits/16a8db078642abcacbeaab8ce4c5267857f18ff2
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 8a25858cfd6a..7d6251cbee9b 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -174,3 +174,6 @@ cffc27daf06c77c0d76bc35d24b929cb9d68c3c9
 
 # fetchurl: nixfmt-rfc-style
 ce21e97a1f20dee15da85c084f9d1148d84f853b
+
+# percona: apply nixfmt
+8d14fa2886fec877690c6d28cfcdba4503dbbcea
