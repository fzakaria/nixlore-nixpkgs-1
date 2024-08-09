From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] firecracker: add techknowlogick as maintainer
Date: Fri, 09 Aug 2024 02:34:43 +0000
Message-ID: <333353.patch.5ad7419dcd89@nixpkgs.nixlore.dev>
In-Reply-To: <333353@nixpkgs.nixlore.dev>
References: <333353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333353/commits/5ad7419dcd89517bc8f743166d7b58dcd0dfaa7e
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firecracker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index c4e705206273..7f93af1ced70 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       thoughtpolice
       qjoly
+      techknowlogick
     ];
   };
 }
