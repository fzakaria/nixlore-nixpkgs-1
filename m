From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] blade-formatter: switch to yarnHooks
Date: Fri, 19 Jul 2024 23:26:22 +0000
Message-ID: <328544.patch.caa7a66dda7a@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544/commits/caa7a66dda7ab36e202cf7bd663f2194d3f31884
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/blade-formatter/package-lock.json      | 13221 ----------------
 pkgs/by-name/bl/blade-formatter/package.nix   |    31 +-
 pkgs/by-name/bl/blade-formatter/update.sh     |    38 -
 3 files changed, 21 insertions(+), 13269 deletions(-)
 delete mode 100644 pkgs/by-name/bl/blade-formatter/package-lock.json
 delete mode 100755 pkgs/by-name/bl/blade-formatter/update.sh

[nixlore: this patch is 507443 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/bl/blade-formatter/package-lock.json b/pkgs/by-name/bl/blade-formatter/package-lock.json
diff --git a/pkgs/by-name/bl/blade-formatter/package.nix b/pkgs/by-name/bl/blade-formatter/package.nix
diff --git a/pkgs/by-name/bl/blade-formatter/update.sh b/pkgs/by-name/bl/blade-formatter/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/caa7a66dda7ab36e202cf7bd663f2194d3f31884.patch
