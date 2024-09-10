From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] .git-blame-ignore-revs: add image files formatting
Date: Tue, 10 Sep 2024 17:18:27 +0000
Message-ID: <341058.patch.6071ee8e31ae@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058/commits/6071ee8e31ae3c51dee1204efa14ae0b1999f40d
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 4714b843f203..4e0fe65ed3c5 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -189,3 +189,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # percona: apply nixfmt
 8d14fa2886fec877690c6d28cfcdba4503dbbcea
+
+# nixos/virtualisation: format image-related files
+88b285c01d84de82c0b2b052fd28eaf6709c2d26
