From: "charB66" <commit.slacked102@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] fix: adding editorconfig plugin in order to pass checks.
Date: Sun, 30 Jun 2024 13:34:01 +0000
Message-ID: <323585.patch.ae8c3c370e0f@nixpkgs.nixlore.dev>
In-Reply-To: <323585@nixpkgs.nixlore.dev>
References: <323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323585/commits/ae8c3c370e0f2a15f3b99032121556e5e01f1152
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 72353244cb63..6ee587e9d152 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -41,4 +41,4 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "exegol";
     maintainers = with maintainers; [ _0b11stan charB66 ];
   };
-}
\ No newline at end of file
+}
