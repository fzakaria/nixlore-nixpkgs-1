From: "siph" <dawkins.chris.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diesel-cli-ext: fix mainProgram name
Date: Mon, 23 Oct 2023 19:08:17 +0000
Message-ID: <263007.patch.efb11caae556@nixpkgs.nixlore.dev>
In-Reply-To: <263007@nixpkgs.nixlore.dev>
References: <263007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263007/commits/efb11caae5563c164373febd4bd23e78f4a5933c
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli-ext/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/diesel-cli-ext/package.nix b/pkgs/by-name/di/diesel-cli-ext/package.nix
index 3e784090398b..7b118b3ce7e0 100644
--- a/pkgs/by-name/di/diesel-cli-ext/package.nix
+++ b/pkgs/by-name/di/diesel-cli-ext/package.nix
@@ -19,6 +19,7 @@ rustPlatform.buildRustPackage rec {
     description = "Provides different tools for projects using the diesel_cli";
     homepage = "https://crates.io/crates/diesel_cli_ext";
     license = with licenses; [ asl20 mit ];
+    mainProgram = "diesel_ext";
     maintainers = with maintainers; [ siph ];
   };
 }
