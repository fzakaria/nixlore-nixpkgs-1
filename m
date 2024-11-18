From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vagrant: mark as broken
Date: Mon, 18 Nov 2024 04:02:12 +0000
Message-ID: <356863.patch.d3d0352bc982@nixpkgs.nixlore.dev>
In-Reply-To: <356863@nixpkgs.nixlore.dev>
References: <356863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356863/commits/d3d0352bc982bc67aa6b924fd0f6d07bfcb60c61
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vagrant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
index 6eb3ceca77aa..60d28318930a 100644
--- a/pkgs/by-name/va/vagrant/package.nix
+++ b/pkgs/by-name/va/vagrant/package.nix
@@ -118,5 +118,6 @@ in buildRubyGem rec {
     license = licenses.bsl11;
     maintainers = with maintainers; [ tylerjl ];
     platforms = with platforms; linux ++ darwin;
+    broken = true; # build fails on darwin and linux
   };
 }
