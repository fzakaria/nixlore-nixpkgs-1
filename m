From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evillimiter: add missing input
Date: Tue, 03 Jun 2025 12:31:30 +0000
Message-ID: <413573.patch.7a10ae514aa3@nixpkgs.nixlore.dev>
In-Reply-To: <413573@nixpkgs.nixlore.dev>
References: <413573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413573/commits/7a10ae514aa371eed9177b0dff330d369ea41bd4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e466b224d874ae7b7c8fa006f7a11463b8f79cd)
---
 pkgs/by-name/ev/evillimiter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ev/evillimiter/package.nix b/pkgs/by-name/ev/evillimiter/package.nix
index b5d79f882ce7..5909e8f74468 100644
--- a/pkgs/by-name/ev/evillimiter/package.nix
+++ b/pkgs/by-name/ev/evillimiter/package.nix
@@ -26,6 +26,7 @@ python3Packages.buildPythonApplication rec {
     iptables
     netaddr
     netifaces
+    setuptools
     scapy
     terminaltables
     tqdm
