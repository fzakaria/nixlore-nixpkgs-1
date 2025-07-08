From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typo remnant from testing
Date: Tue, 08 Jul 2025 22:30:00 +0000
Message-ID: <423642.patch.0969c56af92a@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642/commits/0969c56af92ac90ac2f68753de00553e1bb4ed94
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 73e2233800cc..ff9334c9bd46 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -151,7 +151,7 @@
   withQrencode ? true,
   withRemote ? !stdenv.hostPlatform.isMusl,
   withResolved ? true,
-  withRun0 ? true,
+  withRun0 ? false,
   withShellCompletions ? true,
   withSysusers ? true,
   withSysupdate ? true,
