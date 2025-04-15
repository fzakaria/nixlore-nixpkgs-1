From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gajim: add hlad as maintainer
Date: Tue, 15 Apr 2025 16:50:36 +0000
Message-ID: <398914.patch.73900dd85bf8@nixpkgs.nixlore.dev>
In-Reply-To: <398914@nixpkgs.nixlore.dev>
References: <398914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398914/commits/73900dd85bf843a29ec05440bf1476c124a19b5e
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/gajim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index d06c751e31b1..ae269d516e0f 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -139,6 +139,7 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       raskin
       abbradar
+      hlad
     ];
     downloadPage = "http://gajim.org/download/";
     platforms = lib.platforms.linux;
