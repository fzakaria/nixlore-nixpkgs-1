From: =?utf-8?b?R2VvZmZyZXkg4oCcRnJvZ2V5ZeKAnSBQcmV1ZCdob21tZQ==?= <geoffrey@frogeye.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-away: Add mainProgram
Date: Fri, 06 Jun 2025 21:47:54 +0000
Message-ID: <414594.patch.f374e0c3ef31@nixpkgs.nixlore.dev>
In-Reply-To: <414594@nixpkgs.nixlore.dev>
References: <414594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414594/commits/f374e0c3ef31ce4cfbae6cb755a40cb3373670f2
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-away/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
index f749695c73ed..f800770366b6 100644
--- a/pkgs/by-name/go/go-away/package.nix
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -66,6 +66,7 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://git.gammaspectra.live/git/go-away";
     license = lib.licenses.mit;
+    mainProgram = "go-away";
     maintainers = with lib.maintainers; [ hexa ];
   };
 })
