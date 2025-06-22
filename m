From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/41] nixos/tests/croc: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:23 +0000
Message-ID: <419017.patch.1859d9f295dc@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/1859d9f295dc801933227634999ab30bfa18a2c4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c18f6b91ad15accbf8748c0ce2ba54b1d1ee4e5)
---
 nixos/tests/croc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/croc.nix b/nixos/tests/croc.nix
index 4b6d3f4d85a7..daa8f1ed73db 100644
--- a/nixos/tests/croc.nix
+++ b/nixos/tests/croc.nix
@@ -14,6 +14,7 @@ import ./make-test-python.nix (
       maintainers = [
         equirosa
         SuperSandro2000
+        ryan4yin
       ];
     };
 
