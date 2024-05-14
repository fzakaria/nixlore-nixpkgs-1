From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ovn-lts: 22.03.7 -> 24.03.2
Date: Tue, 14 May 2024 23:25:09 +0000
Message-ID: <311787.patch.df8ea8cdc467@nixpkgs.nixlore.dev>
In-Reply-To: <311787@nixpkgs.nixlore.dev>
References: <311787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311787/commits/df8ea8cdc46757188572936caac181bdbc8a6971
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update LTS major version

https://www.ovn.org/en/releases/24.03/
---
 pkgs/by-name/ov/ovn/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ov/ovn/lts.nix b/pkgs/by-name/ov/ovn/lts.nix
index 26ec2fe7a573..42ab99ff7cc0 100644
--- a/pkgs/by-name/ov/ovn/lts.nix
+++ b/pkgs/by-name/ov/ovn/lts.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "22.03.7";
-  hash = "sha256-HzVzJN1QnMTlv39I7clzciJD/Owm93jFO4qfaE1k6e4=";
-  updateScriptArgs = "--lts=true --regex '22.03.*'";
+  version = "24.03.2";
+  hash = "sha256-pO37MfmvlSd/bU9cGngFEJLnXtZFTqyz1zcYLvFLrrQ=";
+  updateScriptArgs = "--lts=true --regex '24.03.*'";
 }
