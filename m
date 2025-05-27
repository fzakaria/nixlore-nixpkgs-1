From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettyping: 1.0.1 -> 1.1.0
Date: Tue, 27 May 2025 06:29:22 +0000
Message-ID: <411308.patch.332e91d588a2@nixpkgs.nixlore.dev>
In-Reply-To: <411308@nixpkgs.nixlore.dev>
References: <411308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411308/commits/332e91d588a2214bd1018197f52fd00360018e87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettyping/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prettyping/package.nix b/pkgs/by-name/pr/prettyping/package.nix
index 178d7756bfc5..4fcaf047239d 100644
--- a/pkgs/by-name/pr/prettyping/package.nix
+++ b/pkgs/by-name/pr/prettyping/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation rec {
   pname = "prettyping";
-  version = "1.0.1";
+  version = "1.1.0";
   src = fetchFromGitHub {
     owner = "denilsonsa";
     repo = "prettyping";
     rev = "v${version}";
-    sha256 = "05vfaq9y52z40245j47yjk1xaiwrazv15sgjq64w91dfyahjffxf";
+    sha256 = "sha256-GhsoWnhX9xBnupmmHuKW9DA2KFgIzVbSO0CyR2FpJ74=";
   };
 
   installPhase = ''
