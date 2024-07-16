From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-series: add aleksana to maintainers
Date: Tue, 16 Jul 2024 07:29:58 +0000
Message-ID: <327586.patch.026164530237@nixpkgs.nixlore.dev>
In-Reply-To: <327586@nixpkgs.nixlore.dev>
References: <327586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327586/commits/0261645302370ce45aa3e0bcdec8812593480dbe
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-series/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git-series/default.nix b/pkgs/applications/version-management/git-series/default.nix
index 58c186c8c669..9f20e7cab7b8 100644
--- a/pkgs/applications/version-management/git-series/default.nix
+++ b/pkgs/applications/version-management/git-series/default.nix
@@ -58,6 +58,7 @@ rustPlatform.buildRustPackage {
     maintainers = with maintainers; [
       edef
       vmandela
+      aleksana
     ];
     mainProgram = "git-series";
   };
