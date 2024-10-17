From: "miyu" <tommybice1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers section
Date: Thu, 17 Oct 2024 00:13:30 +0000
Message-ID: <349169.patch.5287eab07efe@nixpkgs.nixlore.dev>
In-Reply-To: <349169@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169/commits/5287eab07efeb003817b15fa53466439386b3028
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixedit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
index 07f0090058ad..dc1a8748b387 100644
--- a/pkgs/by-name/ni/nixedit/package.nix
+++ b/pkgs/by-name/ni/nixedit/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "NixOS Multipurpose CLI/TUI Utility";
     license = licenses.gpl3;
     mainProgram = "nixedit";
-    maintainers = [ maintainers.miyu ];
+    maintainers = with maintainers; [ miyu ];
     platforms = lib.platforms.linux;
   };
 })
