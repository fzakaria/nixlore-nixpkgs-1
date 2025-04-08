From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wireguard-go: add winter to maintainers
Date: Tue, 08 Apr 2025 02:49:07 +0000
Message-ID: <396987.patch.72fbd4cd59ca@nixpkgs.nixlore.dev>
In-Reply-To: <396987@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987/commits/72fbd4cd59ca34e198d36b5daa246811bd7224b4
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current maintainers seem to be inactive, and I'm willing to step in
and keep this package alive. :)
---
 pkgs/by-name/wi/wireguard-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index 4b08fd5f5e35..b3101b3da3a2 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -68,6 +68,7 @@ buildGoModule (
       license = licenses.mit;
       maintainers = with maintainers; [
         kirelagin
+        winter
         zx2c4
       ];
       mainProgram = "wireguard-go";
