From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: remove redundant /result entry
Date: Wed, 25 Oct 2023 14:10:02 +0000
Message-ID: <263348.patch.e9162b92502a@nixpkgs.nixlore.dev>
In-Reply-To: <263348@nixpkgs.nixlore.dev>
References: <263348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263348/commits/e9162b92502a3bdd8031ee901491cf6345237da6
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.gitignore b/.gitignore
index f0807473f06b..e9d2f987259d 100644
--- a/.gitignore
+++ b/.gitignore
@@ -16,7 +16,6 @@ repl-result-*
 /doc/NEWS.txt
 /doc/manual.html
 /doc/manual.pdf
-/result
 /source/
 .version-suffix
 
