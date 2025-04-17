From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: Remove execute bit from .nix and .patch files
Date: Thu, 17 Apr 2025 00:10:55 +0000
Message-ID: <399342.patch.473b3b1e0c70@nixpkgs.nixlore.dev>
In-Reply-To: <399342@nixpkgs.nixlore.dev>
References: <399342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399342/commits/473b3b1e0c703b1c8eb3bc0934df1af7abcffc67
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/do/dotherside/package.nix                            | 0
 pkgs/by-name/mc/mcrypt/malloc_to_stdlib.patch                     | 0
 pkgs/by-name/sc/scap-security-guide/package.nix                   | 0
 pkgs/development/python-modules/compliance-trestle/default.nix    | 0
 .../python-modules/datamodel-code-generator/default.nix           | 0
 .../custom-lovelace-modules/vacuum-card/package.nix               | 0
 6 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 pkgs/by-name/do/dotherside/package.nix
 mode change 100755 => 100644 pkgs/by-name/mc/mcrypt/malloc_to_stdlib.patch
 mode change 100755 => 100644 pkgs/by-name/sc/scap-security-guide/package.nix
 mode change 100755 => 100644 pkgs/development/python-modules/compliance-trestle/default.nix
 mode change 100755 => 100644 pkgs/development/python-modules/datamodel-code-generator/default.nix
 mode change 100755 => 100644 pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix

diff --git a/pkgs/by-name/do/dotherside/package.nix b/pkgs/by-name/do/dotherside/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/mc/mcrypt/malloc_to_stdlib.patch b/pkgs/by-name/mc/mcrypt/malloc_to_stdlib.patch
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/development/python-modules/compliance-trestle/default.nix b/pkgs/development/python-modules/compliance-trestle/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix
old mode 100755
new mode 100644
