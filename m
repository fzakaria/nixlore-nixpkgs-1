From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] foliate: add changelog to meta
Date: Fri, 05 Apr 2024 08:39:56 +0000
Message-ID: <301770.patch.f7153e61fec2@nixpkgs.nixlore.dev>
In-Reply-To: <301770@nixpkgs.nixlore.dev>
References: <301770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301770/commits/f7153e61fec2801f6a347faf83933a74d9df0120
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/foliate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
index 4e12d1d414fe..4af8bb359944 100644
--- a/pkgs/applications/office/foliate/default.nix
+++ b/pkgs/applications/office/foliate/default.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
     description = "A simple and modern GTK eBook reader";
     mainProgram = "foliate";
     homepage = "https://johnfactotum.github.io/foliate";
+    changelog = "https://github.com/johnfactotum/foliate/releases/tag/${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ onny ];
   };
