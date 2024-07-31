From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] cmd-polkit: fix meta.mainProgram binary
Date: Wed, 31 Jul 2024 14:22:49 +0000
Message-ID: <331306.patch.f3b5635d2566@nixpkgs.nixlore.dev>
In-Reply-To: <331306@nixpkgs.nixlore.dev>
References: <331306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331306/commits/f3b5635d2566f37ac8c4ceb75a01134f04a2eb60
X-GitHub-Login: joscha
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
