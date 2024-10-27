From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: fix ignoring reverted formatting
Date: Sun, 27 Oct 2024 17:38:51 +0000
Message-ID: <351713.patch.7d0b02d9d3ff@nixpkgs.nixlore.dev>
In-Reply-To: <351713@nixpkgs.nixlore.dev>
References: <351713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351713/commits/7d0b02d9d3ff7ef8f58040bbd706df2fbc3b1b05
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 70194d5cefa6..776f5596fea8 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -194,4 +194,9 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 8d14fa2886fec877690c6d28cfcdba4503dbbcea
 
 # nixos/virtualisation: format image-related files
+# Original formatting commit that was reverted
+04fadac429ca7d6b92025188652376c230205730
+# Revert commit
+4cec81a9959ce612b653860dcca53101a36f328a
+# Final commit that does the formatting
 88b285c01d84de82c0b2b052fd28eaf6709c2d26
