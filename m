From: "darwincereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update package.nix
Date: Sun, 22 Dec 2024 00:44:41 +0000
Message-ID: <367252.patch.8c5f58fa2f58@nixpkgs.nixlore.dev>
In-Reply-To: <367252@nixpkgs.nixlore.dev>
References: <367252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367252/commits/8c5f58fa2f589c375934e3c602805bb9e4fb109d
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index a3e59b1da26d..03bdca2ad2cc 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -23,7 +23,6 @@ buildGoModule rec {
     changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ darwincereska ];
-    platforms = lib.platforms.linux;
     mainProgram = "ahoy";
   };
 }
