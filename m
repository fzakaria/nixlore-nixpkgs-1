From: "WhenFreedom" <97380298+WhenFreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fixed error
Date: Thu, 28 Mar 2024 04:00:05 +0000
Message-ID: <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
In-Reply-To: <299648@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648/commits/36d5149b8bbb035e464549bbdbc179c1e9daa64a
X-GitHub-Login: WhenFreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swhkd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
index 4ad479134e47..d75770f5feba 100644
--- a/pkgs/by-name/sw/swhkd/package.nix
+++ b/pkgs/by-name/sw/swhkd/package.nix
@@ -23,7 +23,7 @@
 
     buildInputs = with pkgs; [
       systemd
-      gcc.cc.libgcc
+      libgcc
     ];
 
     meta = with lib; {
