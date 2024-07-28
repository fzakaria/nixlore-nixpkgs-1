From: "figboy9" <figboy9@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/veilid: fix description link
Date: Sun, 28 Jul 2024 05:48:34 +0000
Message-ID: <330585.patch.56f8f810aeed@nixpkgs.nixlore.dev>
In-Reply-To: <330585@nixpkgs.nixlore.dev>
References: <330585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330585/commits/56f8f810aeedd2b03c4bc390f714875fe522e93a
X-GitHub-Login: figboy9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/veilid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index d0d411bcec48..d471a5f61952 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -87,7 +87,7 @@ in
     settings = mkOption {
       description = ''
         Build veilid-server.conf with nix expression.
-        Check [Configuration Keys](https://veilid.gitlab.io/developer-book/admin/config.html#configuration-keys).
+        Check <link xlink:href="https://veilid.gitlab.io/developer-book/admin/config.html#configuration-keys">Configuration Keys</link>.
       '';
       type = types.submodule {
         freeformType = settingsFormat.type;
