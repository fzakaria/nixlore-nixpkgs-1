From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] update collabora
Date: Wed, 01 May 2024 02:57:01 +0000
Message-ID: <308151.patch.ae5d463980f6@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151/commits/ae5d463980f6055351296641e2a1547d3af83a6c
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/src-collabora/main.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/src-collabora/main.nix b/pkgs/applications/office/libreoffice/src-collabora/main.nix
index 11989940790b..e0228d7148c2 100644
--- a/pkgs/applications/office/libreoffice/src-collabora/main.nix
+++ b/pkgs/applications/office/libreoffice/src-collabora/main.nix
@@ -1,8 +1,9 @@
 {fetchFromGitHub, ...}:
 fetchFromGitHub {
-  hash = "sha256-W+sYXH8cxiFoEHCyg4yTK78JrPoVPsPXi88WtcUuovs=";
+  hash = "sha256-UdQVUICPjHuz+dUvQoKuPZFy8NZ1AaZOOiV8/Rn21Fw=";
   owner = "LibreOffice";
   repo = "core";
-  rev = "058f614e11f900235be7419e98030535979436de";
+  rev = "refs/tags/cp-23.05.7-2"; #23.05.7.2
   fetchSubmodules = true;
+
 }
