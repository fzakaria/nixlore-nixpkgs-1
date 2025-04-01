From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/72] fix wfslib branch in .gitmodules
Date: Tue, 01 Apr 2025 12:36:38 +0000
Message-ID: <395161.patch.b6c05366d28a@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/b6c05366d28aec731ed441bbb967d1c567d78a5e
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitmodules | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.gitmodules b/.gitmodules
index d2742ba1fccd..59a7ea76b2e1 100644
--- a/.gitmodules
+++ b/.gitmodules
@@ -4,4 +4,3 @@
 [submodule "wfslib"]
 	path = wfslib
 	url = https://github.com/koolkdev/wfslib.git
-	branch = workflow-test
