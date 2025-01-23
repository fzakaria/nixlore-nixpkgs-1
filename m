From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update package.nix spelling mistake
Date: Thu, 23 Jan 2025 02:52:15 +0000
Message-ID: <375981.patch.83286bcd31f7@nixpkgs.nixlore.dev>
In-Reply-To: <375981@nixpkgs.nixlore.dev>
References: <375981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375981/commits/83286bcd31f73c997df585283d860ddca54bdfe3
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cast-text/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cast-text/package.nix b/pkgs/by-name/ca/cast-text/package.nix
index 5be3e948307c..193a3451cfb1 100644
--- a/pkgs/by-name/ca/cast-text/package.nix
+++ b/pkgs/by-name/ca/cast-text/package.nix
@@ -19,6 +19,6 @@ buildGoModule rec {
     description = "Zero latency, easy-to-use full-text news terminal reader";
     homepage = "https://github.com/piqoni/cast-text";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ darwincereskax ];
+    maintainers = with lib.maintainers; [ darwincereska ];
   };
 }
