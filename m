From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] handbrake: add mainProgram
Date: Sat, 17 Aug 2024 02:06:23 +0000
Message-ID: <335279.patch.8d3cebf982ec@nixpkgs.nixlore.dev>
In-Reply-To: <335279@nixpkgs.nixlore.dev>
References: <335279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335279/commits/8d3cebf982ece97806c85a99fd6f0246d1e01162
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 261d38e8ea7a..3f9cb86d505b 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -324,6 +324,7 @@ let
       '';
       license = licenses.gpl2Only;
       maintainers = with maintainers; [ Anton-Latukha wmertens ];
+      mainProgram = "HandBrakeCLI";
       platforms = with platforms; unix;
       broken = stdenv.isDarwin;  # https://github.com/NixOS/nixpkgs/pull/297984#issuecomment-2016503434
     };
