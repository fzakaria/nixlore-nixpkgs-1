From: "Jordan Justen" <jljusten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vulkan-cts: Update vk-cts-sources.py for nixfmt
Date: Tue, 18 Mar 2025 22:56:40 +0000
Message-ID: <391105.patch.3c5342565b36@nixpkgs.nixlore.dev>
In-Reply-To: <391105@nixpkgs.nixlore.dev>
References: <391105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391105/commits/3c5342565b36cd6f1ba5815645eb3e58cab20cca
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jordan Justen <jljusten@gmail.com>
---
 pkgs/by-name/vu/vulkan-cts/vk-cts-sources.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-cts/vk-cts-sources.py b/pkgs/by-name/vu/vulkan-cts/vk-cts-sources.py
index f3e42bd82e7a..c987b7b6467d 100755
--- a/pkgs/by-name/vu/vulkan-cts/vk-cts-sources.py
+++ b/pkgs/by-name/vu/vulkan-cts/vk-cts-sources.py
@@ -74,7 +74,7 @@ def main():
                 f.write(f"    hash = \"{hash}\";\n");
                 f.write(f"  }};\n");
 
-        f.write("\n\n  prePatch = ''\n");
+        f.write("\n  prePatch = ''\n");
         f.write("    mkdir -p");
         for pkg in pkgs:
             if isinstance(pkg, fetch_sources.GitRepo):
