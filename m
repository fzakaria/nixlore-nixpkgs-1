From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-cli: inherit version of tctl-next
Date: Wed, 04 Dec 2024 07:31:50 +0000
Message-ID: <361683.patch.49bb843df811@nixpkgs.nixlore.dev>
In-Reply-To: <361683@nixpkgs.nixlore.dev>
References: <361683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361683/commits/49bb843df8118e599d90ed7124e09797368e6a5b
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
index 2f13537432f2..99329977a708 100644
--- a/pkgs/by-name/te/temporal-cli/package.nix
+++ b/pkgs/by-name/te/temporal-cli/package.nix
@@ -101,7 +101,7 @@ let
 in
 symlinkJoin rec {
   pname = "temporal-cli";
-  inherit (tctl) version;
+  inherit (tctl-next) version;
   name = "${pname}-${version}";
 
   paths = [
