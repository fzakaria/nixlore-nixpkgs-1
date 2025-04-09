From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cuda: add sunshine
Date: Wed, 09 Apr 2025 02:36:26 +0000
Message-ID: <397266.patch.1d7763e2fcf4@nixpkgs.nixlore.dev>
In-Reply-To: <397266@nixpkgs.nixlore.dev>
References: <397266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397266/commits/1d7763e2fcf418479ad0fb556f7211ce5d8200d9
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 4ebabe05e1f3..15a88ff5f85b 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -119,6 +119,7 @@ let
       rtabmap = linux;
       saga = linux;
       suitesparse = linux;
+      sunshine = linux;
       truecrack-cuda = linux;
       tts = linux;
       ueberzugpp = linux; # Failed in https://github.com/NixOS/nixpkgs/pull/233581
