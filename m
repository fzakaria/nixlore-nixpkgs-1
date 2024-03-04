From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ryujinx: Enable build on aarch64-linux
Date: Mon, 04 Mar 2024 23:22:59 +0000
Message-ID: <293344.patch.422e7f872faa@nixpkgs.nixlore.dev>
In-Reply-To: <293344@nixpkgs.nixlore.dev>
References: <293344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293344/commits/422e7f872faa6cda0aa07c12b4b18b1b987818c1
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryujinx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
index acbe67ede219..e40960675405 100644
--- a/pkgs/by-name/ry/ryujinx/package.nix
+++ b/pkgs/by-name/ry/ryujinx/package.nix
@@ -134,7 +134,7 @@ buildDotnetModule rec {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ ivar jk artemist ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
     mainProgram = "Ryujinx";
   };
 }
