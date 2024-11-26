From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] Update .git-blame-ignore-revs
Date: Tue, 26 Nov 2024 16:46:06 +0000
Message-ID: <359339.patch.0aa1319ab1b2@nixpkgs.nixlore.dev>
In-Reply-To: <359339@nixpkgs.nixlore.dev>
References: <359339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359339/commits/0aa1319ab1b240bea09f32896b80786456919d9a
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 05ce9aec0135..d771be5b40bd 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -206,3 +206,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # treewide: migrate packages to pkgs/by-name, take 1
 571c71e6f73af34a229414f51585738894211408
+
+# format files with nixfmt (#347275)
+adb9714bd909df283c66bbd641bd631ff50a4260
