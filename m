From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffsubsync: remove future dependency
Date: Sun, 22 Jun 2025 11:30:26 +0000
Message-ID: <418968.patch.b52821ab35eb@nixpkgs.nixlore.dev>
In-Reply-To: <418968@nixpkgs.nixlore.dev>
References: <418968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418968/commits/b52821ab35eb76d4a226d842aff38d5c5fc16618
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffsubsync/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
index 5e7e1dea7679..227181e043aa 100644
--- a/pkgs/by-name/ff/ffsubsync/package.nix
+++ b/pkgs/by-name/ff/ffsubsync/package.nix
@@ -23,7 +23,6 @@ python3.pkgs.buildPythonApplication rec {
     charset-normalizer
     faust-cchardet
     ffmpeg-python
-    future
     numpy
     pkgs.ffmpeg
     pysubs2
