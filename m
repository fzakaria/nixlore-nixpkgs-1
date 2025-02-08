From: "javigomezo" <mail@javigomezo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepalived: add meta.mainProgram
Date: Sat, 08 Feb 2025 08:29:45 +0000
Message-ID: <380296.patch.8e9875265f65@nixpkgs.nixlore.dev>
In-Reply-To: <380296@nixpkgs.nixlore.dev>
References: <380296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380296/commits/8e9875265f6504b27ceb18ee97b22c81bc9ddfa1
X-GitHub-Login: javigomezo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepalived/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/keepalived/package.nix b/pkgs/by-name/ke/keepalived/package.nix
index 7e2e8526a649..338c1908eecc 100644
--- a/pkgs/by-name/ke/keepalived/package.nix
+++ b/pkgs/by-name/ke/keepalived/package.nix
@@ -60,5 +60,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = [ maintainers.raitobezarius ];
+    mainProgram = "keepalived";
   };
 }
