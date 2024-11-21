From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wootility: add returntoreality to maintainers
Date: Thu, 21 Nov 2024 09:12:27 +0000
Message-ID: <357836.patch.65216ff4f3fa@nixpkgs.nixlore.dev>
In-Reply-To: <357836@nixpkgs.nixlore.dev>
References: <357836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357836/commits/65216ff4f3fac48ee4f37ce6f7ff6d10edca7a6d
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wootility/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index bfcb9e13944e..116cba157912 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -51,6 +51,7 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [
       davidtwco
       sodiboo
+      returntoreality
     ];
     mainProgram = "wootility";
   };
