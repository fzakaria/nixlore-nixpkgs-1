From: "Blake Smith" <blakesmith0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] nsq: Add blakesmith as maintainer
Date: Sat, 05 Apr 2025 08:29:58 +0000
Message-ID: <396255.patch.24e5a9ee6127@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/24e5a9ee6127516c4261d955e2a4ed555981069d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ns/nsq/package.nix b/pkgs/by-name/ns/nsq/package.nix
index fd7bc11e0649..f8290cf52916 100644
--- a/pkgs/by-name/ns/nsq/package.nix
+++ b/pkgs/by-name/ns/nsq/package.nix
@@ -29,5 +29,6 @@ buildGoModule rec {
     description = "Realtime distributed messaging platform";
     changelog = "https://github.com/nsqio/nsq/raw/v${version}/ChangeLog.md";
     license = licenses.mit;
+    maintainers = with maintainers; [ blakesmith ];
   };
 }
