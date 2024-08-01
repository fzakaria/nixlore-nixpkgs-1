From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] step-cli: update .git-blame-ignore-revs
Date: Thu, 01 Aug 2024 22:56:16 +0000
Message-ID: <331629.patch.b506b66affa5@nixpkgs.nixlore.dev>
In-Reply-To: <331629@nixpkgs.nixlore.dev>
References: <331629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331629/commits/b506b66affa57a87bde86f3aa8a5508c6958b428
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index d83dc1efe44f..fe5ae020247b 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -156,3 +156,6 @@ bdfde18037f8d9f9b641a4016c8ada4dc4cbf856
 
 # nixos/nvidia: apply nixfmt-rfc-style (#313440)
 fbdcdde04a7caa007e825a8b822c75fab9adb2d6
+
+# step-cli: format package.nix with nixfmt (#331629)
+fc7a83f8b62e90de5679e993d4d49ca014ea013d
