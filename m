From: "summersamara" <126388106+summersamara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Fixup
Date: Sun, 14 Jul 2024 18:27:42 +0000
Message-ID: <327172.patch.15ebd6c89502@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/15ebd6c89502de8652e244fcffffe5788814f2f6
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kerstin <kerstin@erictapen.name>
---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index 60f7b873fb96..24adfd6f4a89 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation {
   '';
 
   patches = [
+    # Some changes the debian/ubuntu developers made over the original source code
     (fetchpatch {
       url = "mirror://ubuntu/pool/universe/h/hexdiff/hexdiff_0.0.53-0ubuntu4.diff.gz";
       sha256 = "sha256-X5ONNp9jeACxsulyowDQJ6REX6bty6L4in0/+rq8Wz4=";
