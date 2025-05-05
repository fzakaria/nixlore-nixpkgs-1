From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] octodns-providers.ddns: use meta.teams
Date: Mon, 05 May 2025 19:26:38 +0000
Message-ID: <404452.patch.a61ff0d739c9@nixpkgs.nixlore.dev>
In-Reply-To: <404452@nixpkgs.nixlore.dev>
References: <404452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404452/commits/a61ff0d739c92be24458c2588ff95a896f0f9e9d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/ddns/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octodns/providers/ddns/package.nix b/pkgs/by-name/oc/octodns/providers/ddns/package.nix
index 084e96636c20..7e85749868dc 100644
--- a/pkgs/by-name/oc/octodns/providers/ddns/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/ddns/package.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-ddns";
     changelog = "https://github.com/octodns/octodns-ddns/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = lib.teams.octodns.members ++ [ lib.maintainers.provokateurin ];
+    maintainers = [ lib.maintainers.provokateurin ];
+    teams = [ lib.teams.octodns ];
   };
 }
