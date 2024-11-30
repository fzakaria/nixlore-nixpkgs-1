From: "Ritiek Malhotra" <ritiekmalhotra123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discordchatexporter-cli: support all unix platforms
Date: Sat, 30 Nov 2024 10:49:04 +0000
Message-ID: <360371.patch.1b0f797f91c5@nixpkgs.nixlore.dev>
In-Reply-To: <360371@nixpkgs.nixlore.dev>
References: <360371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360371/commits/1b0f797f91c5e6343097a6c071d686d0a820677c
X-GitHub-Login: ritiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discordchatexporter-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discordchatexporter-cli/package.nix b/pkgs/by-name/di/discordchatexporter-cli/package.nix
index 68722d2c6142..81a3b2fa09df 100644
--- a/pkgs/by-name/di/discordchatexporter-cli/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-cli/package.nix
@@ -40,7 +40,7 @@ buildDotnetModule rec {
     license = licenses.gpl3Plus;
     changelog = "https://github.com/Tyrrrz/DiscordChatExporter/blob/${version}/Changelog.md";
     maintainers = with maintainers; [ ];
-    platforms = [ "x86_64-linux" ];
+    platforms = platforms.unix;
     mainProgram = "discordchatexporter-cli";
   };
 }
