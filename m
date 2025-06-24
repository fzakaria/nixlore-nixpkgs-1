From: "nerdbude" <post@nerbude.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] adding dsym to realease notes as new package
Date: Tue, 24 Jun 2025 08:38:20 +0000
Message-ID: <419494.patch.757df256a9eb@nixpkgs.nixlore.dev>
In-Reply-To: <419494@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494/commits/757df256a9eba4e17f066895dd0e173aa6c1404f
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 8d7fabaf2d59..4c570ef707fa 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -50,7 +50,9 @@
 
 - [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
 
-- [mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
+[mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
+
+[dsym](https://github.com/nerdbude/dsym), a small lightweight dotfile manager written in Python. Available as [programs.dsym](#opt-programs.dsym.enable).
 
 - [dsym](https://github.com/nerdbude/dsym), a small lightweight dotfile manager written in Python. Available as [programs.dsym](#opt-programs.dsym.enable).
 
