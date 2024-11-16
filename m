From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nb: prefer `hash` rather than `sha256` in fetchFromGitHub
Date: Sat, 16 Nov 2024 03:04:09 +0000
Message-ID: <356336.patch.463a8461b544@nixpkgs.nixlore.dev>
In-Reply-To: <356336@nixpkgs.nixlore.dev>
References: <356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356336/commits/463a8461b54486b2c698258e34ee91db20e062a7
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/356336/files#r1865416515

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/by-name/nb/nb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nb/nb/package.nix b/pkgs/by-name/nb/nb/package.nix
index 624651e1ac5d..c94a44bc7cbd 100644
--- a/pkgs/by-name/nb/nb/package.nix
+++ b/pkgs/by-name/nb/nb/package.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "xwmx";
     repo = "nb";
     rev = version;
-    sha256 = "sha256-VcYE1luwNtdrOmjTDKkIAX9rmcbFyCBtnib+c9FyJuA=";
+    hash = "sha256-VcYE1luwNtdrOmjTDKkIAX9rmcbFyCBtnib+c9FyJuA=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
