From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/42] mcontrolcenter: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:43 +0000
Message-ID: <579597.patch.789132803669@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/789132803669a36ad3ca3ed209ee9931cfc7f340
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091943.C7Zf_5eGtln6p2_XUcafAIZrUS9BpzDJDiPcfO0SdJo@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/mc/mcontrolcenter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
index bccafd9ed5aa..41748b5bcf8a 100644
--- a/pkgs/by-name/mc/mcontrolcenter/package.nix
+++ b/pkgs/by-name/mc/mcontrolcenter/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 mcontrolcenter $out/bin/mcontrolcenter
     install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
     install -Dm644 ../resources/mcontrolcenter.svg $out/share/icons/hicolor/scalable/apps/mcontrolcenter.svg
+    install -Dm644 ../resources/mcontrolcenter.appdata.xml -t $out/share/metainfo
     install -Dm644 ../src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
     install -Dm644 ../src/helper/mcontrolcenter.helper.service $out/share/dbus-1/system-services/mcontrolcenter.helper.service
     runHook postInstall
