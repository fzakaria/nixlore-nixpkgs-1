From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] renode: add znaniye as maintainer
Date: Sun, 22 Jun 2025 23:04:10 +0000
Message-ID: <419116.patch.5bb23b5abbd6@nixpkgs.nixlore.dev>
In-Reply-To: <419116@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116/commits/5bb23b5abbd6e8a9da7d98e2b7f40012c21e9b5d
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index a2784bbef48b..85f4a4dd846d 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -193,7 +193,10 @@ buildDotnetModule rec {
     downloadPage = "https://github.com/renode/renode";
     homepage = "https://renode.io";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ otavio ];
+    maintainers = with lib.maintainers; [
+      otavio
+      znaniye
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
