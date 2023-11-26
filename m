From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nitrokey-app: add changelog to meta
Date: Sun, 26 Nov 2023 10:31:38 +0000
Message-ID: <270097.patch.03e44c932bbe@nixpkgs.nixlore.dev>
In-Reply-To: <270097@nixpkgs.nixlore.dev>
References: <270097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270097/commits/03e44c932bbe94bb68410be4c60ebf3cca132a2d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nitrokey-app/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/nitrokey-app/default.nix b/pkgs/tools/security/nitrokey-app/default.nix
index dd8dc363788e..440c0794bcbf 100644
--- a/pkgs/tools/security/nitrokey-app/default.nix
+++ b/pkgs/tools/security/nitrokey-app/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
        See https://www.nitrokey.com/ for more information.
     '';
     homepage         = "https://github.com/Nitrokey/nitrokey-app";
+    changelog = "https://github.com/Nitrokey/nitrokey-app/releases/tag/v${version}";
     license          = licenses.gpl3Plus;
     maintainers      = with maintainers; [ kaiha panicgh ];
   };
