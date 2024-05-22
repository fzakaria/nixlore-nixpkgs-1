From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] killerbee: limit platform support
Date: Wed, 22 May 2024 08:21:20 +0000
Message-ID: <313598.patch.bf6276ffa872@nixpkgs.nixlore.dev>
In-Reply-To: <313598@nixpkgs.nixlore.dev>
References: <313598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313598/commits/bf6276ffa8727001423f6a447b08e0c8756de2f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/killerbee/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ki/killerbee/package.nix b/pkgs/by-name/ki/killerbee/package.nix
index 3fd58b08b267..040aa252e847 100644
--- a/pkgs/by-name/ki/killerbee/package.nix
+++ b/pkgs/by-name/ki/killerbee/package.nix
@@ -36,5 +36,6 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/riverloopsec/killerbee/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    platforms = platforms.linux;
   };
 }
