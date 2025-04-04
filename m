From: "Blake Smith" <blakesmith0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsq: Add blakesmith as maintainer
Date: Fri, 04 Apr 2025 04:33:44 +0000
Message-ID: <395926.patch.24e5a9ee6127@nixpkgs.nixlore.dev>
In-Reply-To: <395926@nixpkgs.nixlore.dev>
References: <395926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395926/commits/24e5a9ee6127516c4261d955e2a4ed555981069d
X-GitHub-Login: blakesmith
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
