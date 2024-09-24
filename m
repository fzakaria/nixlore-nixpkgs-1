From: "Chatnoir Miki" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc: backport misskey to 24.05
Date: Tue, 24 Sep 2024 02:44:55 +0000
Message-ID: <344103.patch.0a887773b56e@nixpkgs.nixlore.dev>
In-Reply-To: <344103@nixpkgs.nixlore.dev>
References: <344103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344103/commits/0a887773b56eea92293533749e63028eead3562c
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index c14e10d4a38e..c1a4a060315f 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -140,6 +140,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [Mihomo](https://github.com/MetaCubeX/mihomo/tree/Alpha), a rule-based proxy in Go. Available as [services.mihomo.enable](#opt-services.mihomo.enable).
 
+- [Misskey](https://github.com/misskey-dev/misskey), an interplanetary microblogging platform. Available as [services.misskey](#opt-services.misskey.enable).
+
 - [Monado](https://monado.freedesktop.org/), an open source XR runtime. Available as [services.monado](#opt-services.monado.enable).
 
 - [Netbird](https://netbird.io), an open-source VPN management platform, now has a self-hosted management server. Available as [services.netbird.server](#opt-services.netbird.server.enable).
