From: "peigongdsd" <51317171+peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add peigongdsd to maintainers
Date: Thu, 13 Jun 2024 21:14:18 +0000
Message-ID: <319654.patch.eb24c8d40dec@nixpkgs.nixlore.dev>
In-Reply-To: <319654@nixpkgs.nixlore.dev>
References: <319654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319654/commits/eb24c8d40dec7237cb20bc722784a005e9c8a103
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/kvmtool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
index 80e74e7d205b..b3e20aacd4e0 100644
--- a/pkgs/applications/virtualization/kvmtool/default.nix
+++ b/pkgs/applications/virtualization/kvmtool/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     description = "Lightweight tool for hosting KVM guests";
     homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/tree/README";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ astro mfrw ];
+    maintainers = with maintainers; [ astro mfrw peigongdsd ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
     mainProgram = "lkvm";
   };
