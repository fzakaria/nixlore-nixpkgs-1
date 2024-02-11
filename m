From: "aikoo7" <79667753+aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: change sillytavern categories to "Network;Chat"
Date: Sun, 11 Feb 2024 01:27:53 +0000
Message-ID: <287908.patch.77f13af49bd9@nixpkgs.nixlore.dev>
In-Reply-To: <287908@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908/commits/77f13af49bd9800c68173b44e6da68b6b03fef58
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Andrew Morgan <1342360+anoadragon453@users.noreply.github.com>
---
 pkgs/by-name/si/sillytavern/sillytavern.desktop | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sillytavern/sillytavern.desktop b/pkgs/by-name/si/sillytavern/sillytavern.desktop
index cd5fc4a1fa87..865f4db1c3f4 100644
--- a/pkgs/by-name/si/sillytavern/sillytavern.desktop
+++ b/pkgs/by-name/si/sillytavern/sillytavern.desktop
@@ -5,5 +5,5 @@ Name=SillyTavern
 Exec=sillytavern
 Terminal=true
 Hidden=false
-Categories=Education
+Categories=Network;Chat
 Comment="LLM Frontend for Power Users"
