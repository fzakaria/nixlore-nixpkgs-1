From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/by-name/tt/ttymer/package.nix
Date: Wed, 22 Jan 2025 20:21:39 +0000
Message-ID: <375920.patch.8682229bd0d6@nixpkgs.nixlore.dev>
In-Reply-To: <375920@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920/commits/8682229bd0d69e13bd6cc0a2352f692fa6f98150
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/tt/ttymer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
index 7f795ff45fad..6fc32fb60b2e 100644
--- a/pkgs/by-name/tt/ttymer/package.nix
+++ b/pkgs/by-name/tt/ttymer/package.nix
@@ -6,6 +6,7 @@
 buildGoModule rec {
   pname = "ttymer";
   version = "1.0.1";
+
   src = fetchFromGitHub {
     owner = "darwincereska";
     repo = "ttymer";
