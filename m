From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: add use hash instead of sha256 attribute for fetchHex and buildHex
Date: Thu, 13 Mar 2025 14:52:24 +0000
Message-ID: <389523.patch.72a4ed8b204c@nixpkgs.nixlore.dev>
In-Reply-To: <389523@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523/commits/72a4ed8b204c97edbbba68261cedb2c24d5018df
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index e19d9f17cfb7..9c93b78e0aff 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -241,3 +241,6 @@ e0fe216f4912dd88a021d12a44155fd2cfeb31c8
 
 # nixos/iso-image.nix: nixfmt
 da9a092c34cef6947d7aee2b134f61df45171631
+
+# treewide: add use hash instead of sha256 attribute for fetchHex and buildHex
+64e07521ccd99b88b7e879635fd47b5c0f612b54
