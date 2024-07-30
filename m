From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmd-polkit: fix meta.mainProgram binary
Date: Tue, 30 Jul 2024 18:47:42 +0000
Message-ID: <331140.patch.f3b5635d2566@nixpkgs.nixlore.dev>
In-Reply-To: <331140@nixpkgs.nixlore.dev>
References: <331140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331140/commits/f3b5635d2566f37ac8c4ceb75a01134f04a2eb60
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmd-polkit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cm/cmd-polkit/package.nix b/pkgs/by-name/cm/cmd-polkit/package.nix
index 0a0c813f919d..4ab3eb53d8ad 100644
--- a/pkgs/by-name/cm/cmd-polkit/package.nix
+++ b/pkgs/by-name/cm/cmd-polkit/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/OmarCastro/cmd-polkit/blob/${finalAttrs.src.rev}/CHANGELOG";
     license = licenses.lgpl21Only;
     maintainers = with maintainers; [ daru-san ];
-    mainProgram = "cmd-polkit";
+    mainProgram = "cmd-polkit-agent";
     platforms = platforms.linux;
   };
 })
