From: "MartinNikov" <99672862+MartinNikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry: Add `meta.mainProgram`
Date: Fri, 08 Dec 2023 21:48:26 +0000
Message-ID: <272994.patch.611f9056299f@nixpkgs.nixlore.dev>
In-Reply-To: <272994@nixpkgs.nixlore.dev>
References: <272994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272994/commits/611f9056299f0d76a0880e579f8dd6184c010c77
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6fdd6cb49dee138fdc634e002f015419e48a6596)
---
 pkgs/development/tools/yarn-berry/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
index e9ae6ef416a0..d52d6d27e880 100644
--- a/pkgs/development/tools/yarn-berry/default.nix
+++ b/pkgs/development/tools/yarn-berry/default.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd2;
     maintainers = with maintainers; [ ryota-ka thehedgeh0g ];
     platforms = platforms.unix;
+    mainProgram = "yarn";
   };
 }
