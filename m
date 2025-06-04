From: "Thomas Laich" <thomaslaich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix meta
Date: Wed, 04 Jun 2025 09:52:09 +0000
Message-ID: <413857.patch.1a7d500fd7d7@nixpkgs.nixlore.dev>
In-Reply-To: <413857@nixpkgs.nixlore.dev>
References: <413857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413857/commits/1a7d500fd7d74d3de4cafaa49194c4ef491186e3
X-GitHub-Login: thomaslaich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index 8462fb6749a3..2f43bdede4fa 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -13,6 +13,6 @@ buildDotnetGlobalTool {
     changelog = "https://github.com/belav/csharpier/blob/main/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ zoriya ];
-    mainProgram = "dotnet-csharpier";
+    mainProgram = "csharpier";
   };
 }
