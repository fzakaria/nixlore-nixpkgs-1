From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] omnisharp-roslyn: add maintainer gepbird
Date: Sun, 22 Sep 2024 10:02:12 +0000
Message-ID: <343690.patch.1e56561c12fb@nixpkgs.nixlore.dev>
In-Reply-To: <343690@nixpkgs.nixlore.dev>
References: <343690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343690/commits/1e56561c12fb90d1e861e2cf5547622de6c5ce68
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnisharp-roslyn/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omnisharp-roslyn/package.nix b/pkgs/by-name/om/omnisharp-roslyn/package.nix
index 098187ce981a..5ca7c3290eab 100644
--- a/pkgs/by-name/om/omnisharp-roslyn/package.nix
+++ b/pkgs/by-name/om/omnisharp-roslyn/package.nix
@@ -112,10 +112,11 @@ let
       ];
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
-        tesq0
-        ericdallo
         corngood
+        ericdallo
+        gepbird
         mdarocha
+        tesq0
       ];
       mainProgram = "OmniSharp";
     };
