From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove future dependency from duplicity since upstream no longer depends on it
Date: Fri, 20 Jun 2025 21:56:11 +0000
Message-ID: <418556.patch.9de3e058057e@nixpkgs.nixlore.dev>
In-Reply-To: <418556@nixpkgs.nixlore.dev>
References: <418556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418556/commits/9de3e058057ef29666b0af2789725ff2bd3e9cd6
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicity/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index b8d2d4f6392d..2759f75d337b 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -92,7 +92,6 @@ let
         pycrypto
         # Currently marked as broken.
         # pydrive2
-        future
       ]
       ++ paramiko.optional-dependencies.invoke;
 
