From: "RoyDubnium" <72664566+RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ollama: add roydubnium as maintainer
Date: Sat, 08 Jun 2024 22:29:58 +0000
Message-ID: <318381.patch.bdcb30d5dbcf@nixpkgs.nixlore.dev>
In-Reply-To: <318381@nixpkgs.nixlore.dev>
References: <318381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318381/commits/bdcb30d5dbcf42b172c34bd09f9081359d40a15a
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 66bf3ca03652..ca539b643420 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -213,6 +213,6 @@ goBuild ((lib.optionalAttrs enableRocm {
     license = licenses.mit;
     platforms = platforms.unix;
     mainProgram = "ollama";
-    maintainers = with maintainers; [ abysssol dit7ya elohmeier ];
+    maintainers = with maintainers; [ abysssol dit7ya elohmeier roydubnium ];
   };
 })
