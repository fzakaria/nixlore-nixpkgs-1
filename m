From: "sirburpalot" <1429516+sirburpalot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] far2l: replace xercesc with libxml2 in dependencies due to changes in 2.6.5
Date: Sun, 22 Jun 2025 14:35:37 +0000
Message-ID: <419004.patch.9bb13b90358c@nixpkgs.nixlore.dev>
In-Reply-To: <419004@nixpkgs.nixlore.dev>
References: <419004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419004/commits/9bb13b90358c24d817318983d47657d5654a149c
X-GitHub-Login: debushoukun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 4c817460ff92..b0a26eac4d33 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -27,7 +27,7 @@
   # Plugins
   withColorer ? true,
   spdlog,
-  xercesc,
+  libxml2,
   withMultiArc ? true,
   libarchive,
   pcre,
