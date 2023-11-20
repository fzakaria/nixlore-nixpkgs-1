From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zsteg: set mainProgram
Date: Mon, 20 Nov 2023 17:57:21 +0000
Message-ID: <268784.patch.9c45496f9b45@nixpkgs.nixlore.dev>
In-Reply-To: <268784@nixpkgs.nixlore.dev>
References: <268784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268784/commits/9c45496f9b45dec601abd078bc949deaae2775f3
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/zsteg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/zsteg/default.nix b/pkgs/tools/security/zsteg/default.nix
index 7c997f6e51de..a2134d468f00 100644
--- a/pkgs/tools/security/zsteg/default.nix
+++ b/pkgs/tools/security/zsteg/default.nix
@@ -12,5 +12,6 @@ bundlerApp {
     homepage = "http://zed.0xff.me/";
     license = licenses.mit;
     maintainers = with maintainers; [ applePrincess h7x4 ];
+    mainProgram = "zsteg";
   };
 }
