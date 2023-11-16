From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainer: add ivan770
Date: Thu, 16 Nov 2023 00:09:19 +0000
Message-ID: <267765.patch.3598eed0f5c3@nixpkgs.nixlore.dev>
In-Reply-To: <267765@nixpkgs.nixlore.dev>
References: <267765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267765/commits/3598eed0f5c31a8cdbb0b31f4f73d2ceeb7fb857
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 6 ++++++
 pkgs/by-name/sw/sway-overfocus/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 911f71a2cf05..414af6d70683 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7781,6 +7781,12 @@
     githubId = 4458;
     name = "Ivan Kozik";
   };
+  ivan770 = {
+    email = "ivan@ivan770.me";
+    github = "ivan770";
+    githubId = 14003886;
+    name = "Ivan Leshchenko";
+  };
   ivan-babrou = {
     email = "nixpkgs@ivan.computer";
     name = "Ivan Babrou";
diff --git a/pkgs/by-name/sw/sway-overfocus/package.nix b/pkgs/by-name/sw/sway-overfocus/package.nix
index 685ffd5b2fc0..08b6158d4f11 100644
--- a/pkgs/by-name/sw/sway-overfocus/package.nix
+++ b/pkgs/by-name/sw/sway-overfocus/package.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/korreman/sway-overfocus";
     changelog = "https://github.com/korreman/sway-overfocus/releases/tag/${src.rev}";
     license = licenses.mit;
+    maintainers = [ maintainers.ivan770 ];
     mainProgram = "sway-overfocus";
   };
 }
