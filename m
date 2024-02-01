From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beam.beamLib.callLFE: update src
Date: Thu, 01 Feb 2024 03:49:59 +0000
Message-ID: <285410.patch.a594d95f9efb@nixpkgs.nixlore.dev>
In-Reply-To: <285410@nixpkgs.nixlore.dev>
References: <285410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285410/commits/a594d95f9efb1c4c0973da1faddfe2738c8234e4
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update owner from rvirding to lfe, as it was moved at least a couple years ago.
---
 pkgs/development/interpreters/lfe/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lfe/generic-builder.nix b/pkgs/development/interpreters/lfe/generic-builder.nix
index 5e6016d4e97e..2e2dfcf91cc7 100644
--- a/pkgs/development/interpreters/lfe/generic-builder.nix
+++ b/pkgs/development/interpreters/lfe/generic-builder.nix
@@ -5,7 +5,7 @@
 , maximumOTPVersion
 , sha256 ? null
 , rev ? version
-, src ? fetchFromGitHub { inherit rev sha256; owner = "rvirding"; repo = "lfe"; }
+, src ? fetchFromGitHub { inherit rev sha256; owner = "lfe"; repo = "lfe"; }
 , patches ? []
 }:
 
