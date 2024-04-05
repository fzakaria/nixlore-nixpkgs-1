From: "hakan-demirli" <78746991+hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add sourceProvenance
Date: Fri, 05 Apr 2024 19:35:19 +0000
Message-ID: <301909.patch.5e1411181013@nixpkgs.nixlore.dev>
In-Reply-To: <301909@nixpkgs.nixlore.dev>
References: <301909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301909/commits/5e1411181013e2a73d652d0fb2938e2e809b5c89
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/development/tools/scalafix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
index e3e24bd934f2..baf81acc40f6 100644
--- a/pkgs/development/tools/scalafix/default.nix
+++ b/pkgs/development/tools/scalafix/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (
       homepage = "https://scalacenter.github.io/scalafix/";
       license = licenses.bsd3;
       maintainers = [maintainers.tomahna];
+      sourceProvenance = with sourceTypes; [ binaryBytecode ];
     };
   }
 )
