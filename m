From: "tri-ler" <tylerh689@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] remove trailing whitespace
Date: Fri, 14 Jun 2024 22:18:58 +0000
Message-ID: <319926.patch.d4cd69d7a704@nixpkgs.nixlore.dev>
In-Reply-To: <319926@nixpkgs.nixlore.dev>
References: <319926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319926/commits/d4cd69d7a704452a3bd394d916ec915cb88b8e9e
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index 839219c19950..5c437632dae7 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -320,7 +320,7 @@ in
       sha256 = "sha256-cAUXe/lRTqYuWnrRiNDuDjcayL5yV9/PtTd9oeSC8KA=";
     };
 
-    propagatedBuildInputs = with super; [ 
+    propagatedBuildInputs = with super; [
       backoff
       sentry-sdk
       bson
