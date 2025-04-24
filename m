From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] WIP: fix whitespace
Date: Thu, 24 Apr 2025 16:44:13 +0000
Message-ID: <401493.patch.1dc6e739b511@nixpkgs.nixlore.dev>
In-Reply-To: <401493@nixpkgs.nixlore.dev>
References: <401493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401493/commits/1dc6e739b511cd8106421badbb6ed0063e95031b
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/os-specific/linux/kmod/parallel_sign.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/parallel_sign.py b/pkgs/os-specific/linux/kmod/parallel_sign.py
index bebe4aadc535..f84b32af23e9 100644
--- a/pkgs/os-specific/linux/kmod/parallel_sign.py
+++ b/pkgs/os-specific/linux/kmod/parallel_sign.py
@@ -62,7 +62,7 @@ for (dirpath, dirnames, filenames) in os.walk(build_path):
         # early continue for non-modules
         if filename.find(".ko") == -1:
             continue
-        
+
         jobs.append((dirpath, filename))
 
 num_cores = multiprocessing.cpu_count()
