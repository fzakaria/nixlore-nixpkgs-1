From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/release-notes: add notes for zcfan module init
Date: Tue, 12 Aug 2025 23:09:11 +0000
Message-ID: <433230.patch.e91aa43481d8@nixpkgs.nixlore.dev>
In-Reply-To: <433230@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230/commits/e91aa43481d89c0f7a4764e5a3f0fa710c25100d
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7e9db9d9c7fd..6b2089c9dbb3 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [zcfan](https://github.com/cdown/zcfan), a zero-configuration fan daemon for ThinkPads. Available as [services.zcfan](#opt-services.zcfan.enable).
+
 - [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
