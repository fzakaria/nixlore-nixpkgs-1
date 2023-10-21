From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dave: mark as broken
Date: Sat, 21 Oct 2023 15:12:53 +0000
Message-ID: <262563.patch.08197bd84a4c@nixpkgs.nixlore.dev>
In-Reply-To: <262563@nixpkgs.nixlore.dev>
References: <262563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262563/commits/08197bd84a4c2845e962c763f9d804f8122d677d
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/dave/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/dave/default.nix b/pkgs/servers/http/dave/default.nix
index dce4854d0660..dc8f083058c6 100644
--- a/pkgs/servers/http/dave/default.nix
+++ b/pkgs/servers/http/dave/default.nix
@@ -22,5 +22,6 @@ buildGoModule rec {
     description = "A totally simple and very easy to configure stand alone webdav server";
     license = licenses.asl20;
     maintainers = with maintainers; [ lunik1 ];
+    broken = true; # unmaintained, to be removed before 24.05
   };
 }
