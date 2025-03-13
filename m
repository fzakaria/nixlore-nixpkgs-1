From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: add use hash instead of sha256 attrbute for sri hashes
Date: Thu, 13 Mar 2025 08:57:06 +0000
Message-ID: <389461.patch.de91eedf593c@nixpkgs.nixlore.dev>
In-Reply-To: <389461@nixpkgs.nixlore.dev>
References: <389461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389461/commits/de91eedf593c18164794afb1323181502f913c5b
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 2bf64b3a1986..41cdc91eb17f 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -238,3 +238,6 @@ e0fe216f4912dd88a021d12a44155fd2cfeb31c8
 
 # nixos/movim: format with nixfmt-rfc-style
 43c1654cae47cbf987cb63758c06245fa95c1e3b
+
+# treewide: use hash instead of sha256 attrbute for sri hashes
+29d421a3c01ff60d9377e8d3395cdd338cd5c870
