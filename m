From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Ignore Direnv files
Date: Tue, 09 Jul 2024 09:30:17 +0000
Message-ID: <325793.patch.b6a66cbdd2fe@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793/commits/b6a66cbdd2fee720441bcb052f4f4de41ff62456
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitignore b/.gitignore
index e9db2abd3c1e..f6bc21ef41c9 100644
--- a/.gitignore
+++ b/.gitignore
@@ -20,6 +20,8 @@ tags
 /doc/manual.pdf
 /source/
 .version-suffix
+.direnv
+.envrc
 
 .DS_Store
 .mypy_cache
