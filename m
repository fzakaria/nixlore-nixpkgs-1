From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] kube-router: maintainers: drop colemickens
Date: Mon, 23 Dec 2024 19:01:37 +0000
Message-ID: <367728.patch.1a7cea48b63e@nixpkgs.nixlore.dev>
In-Reply-To: <367728@nixpkgs.nixlore.dev>
References: <367728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367728/commits/1a7cea48b63e5f0ba44daae48630519e6e04fd3c
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-router/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kube-router/package.nix b/pkgs/by-name/ku/kube-router/package.nix
index dca45e008087..0e2a0baeeba9 100644
--- a/pkgs/by-name/ku/kube-router/package.nix
+++ b/pkgs/by-name/ku/kube-router/package.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
     description = "All-in-one router, firewall and service proxy for Kubernetes";
     mainProgram = "kube-router";
     license = licenses.asl20;
-    maintainers = with maintainers; [ colemickens johanot ];
+    maintainers = with maintainers; [ johanot ];
     platforms = platforms.linux;
   };
 }
