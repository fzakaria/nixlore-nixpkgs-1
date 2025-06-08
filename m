From: "jack" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptables: add meta.mainProgram
Date: Sun, 08 Jun 2025 10:45:47 +0000
Message-ID: <414980.patch.f2b4d9b9b05f@nixpkgs.nixlore.dev>
In-Reply-To: <414980@nixpkgs.nixlore.dev>
References: <414980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414980/commits/f2b4d9b9b05f49753ffef7094dc85c1f45b828c2
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/iptables/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
index b0737e3e8d6a..a37b6cb4ac95 100644
--- a/pkgs/os-specific/linux/iptables/default.nix
+++ b/pkgs/os-specific/linux/iptables/default.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation rec {
     description = "Program to configure the Linux IP packet filtering ruleset";
     homepage = "https://www.netfilter.org/projects/iptables/index.html";
     platforms = platforms.linux;
+    mainProgram = "iptables";
     maintainers = with maintainers; [ fpletz ];
     license = licenses.gpl2Plus;
     downloadPage = "https://www.netfilter.org/projects/iptables/files/";
