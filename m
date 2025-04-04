From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: enable build on `aarch64-darwin`
Date: Fri, 04 Apr 2025 09:04:14 +0000
Message-ID: <395969.patch.890f2a21bf2f@nixpkgs.nixlore.dev>
In-Reply-To: <395969@nixpkgs.nixlore.dev>
References: <395969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395969/commits/890f2a21bf2f0835df85a6a11003d4e7c8cbe106
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CodeChecker successfully builds on `aarch64-darwin`.
---
 pkgs/by-name/co/codechecker/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index f09011e8e68b..38b189f5a959 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -122,6 +122,5 @@ python3Packages.buildPythonApplication rec {
       felixsinger
     ];
     mainProgram = "CodeChecker";
-    platforms = platforms.linux;
   };
 }
