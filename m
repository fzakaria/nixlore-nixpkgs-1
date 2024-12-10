From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: Add treewide reformat pass 1
Date: Tue, 10 Dec 2024 17:49:15 +0000
Message-ID: <363995.patch.018f8c53d2a6@nixpkgs.nixlore.dev>
In-Reply-To: <363995@nixpkgs.nixlore.dev>
References: <363995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363995/commits/018f8c53d2a6960af7313e4d4561f9ec57b8628e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 05ce9aec0135..626fa4b73299 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -206,3 +206,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # treewide: migrate packages to pkgs/by-name, take 1
 571c71e6f73af34a229414f51585738894211408
+
+# treewide nixfmt reformat pass 1, master, staging and staging-next
+d9d87c51960050e89c79e4025082ed965e770d68
