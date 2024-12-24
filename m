From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update pkgs/by-name/nc/ncp/package.nix
Date: Tue, 24 Dec 2024 20:07:24 +0000
Message-ID: <367993.patch.49992c55dabf@nixpkgs.nixlore.dev>
In-Reply-To: <367993@nixpkgs.nixlore.dev>
References: <367993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367993/commits/49992c55dabfa717a08fa0a473a85387adb6192f
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/by-name/nc/ncp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncp/package.nix b/pkgs/by-name/nc/ncp/package.nix
index 71081ab40173..c707ad2cad49 100644
--- a/pkgs/by-name/nc/ncp/package.nix
+++ b/pkgs/by-name/nc/ncp/package.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
   vendorHash = "sha256-Q6nYI9u5Jl7rxv8b8tLVTLhbJw5GSe/Sl+QOK285E8I=";
 
   meta = {
-    description = "Effortlessly transfer files and folders, to and from your NFS server.";
+    description = "Effortlessly transfer files and folders, to and from your NFS server";
     homepage = "https://github.com/kha7iq/ncp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ darwincereska ];
