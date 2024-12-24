From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Update pkgs/by-name/nc/ncp/package.nix
Date: Tue, 24 Dec 2024 20:07:25 +0000
Message-ID: <367993.patch.75ee3329f30c@nixpkgs.nixlore.dev>
In-Reply-To: <367993@nixpkgs.nixlore.dev>
References: <367993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367993/commits/75ee3329f30cd1a5b1609814239161bc8faa7840
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/by-name/nc/ncp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncp/package.nix b/pkgs/by-name/nc/ncp/package.nix
index c707ad2cad49..8f596dfd11f5 100644
--- a/pkgs/by-name/nc/ncp/package.nix
+++ b/pkgs/by-name/nc/ncp/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "kha7iq";
     repo = "ncp";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-3YqY7FtpwYHgZuroICrtI8tvTZCiU2xlWOFCGRgbmPo=";
   };
   vendorHash = "sha256-Q6nYI9u5Jl7rxv8b8tLVTLhbJw5GSe/Sl+QOK285E8I=";
