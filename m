From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pico-sdk: put finalAttrs change in .git-blame-ignore-revs
Date: Tue, 23 Jul 2024 16:00:18 +0000
Message-ID: <329438.patch.d6222caf7691@nixpkgs.nixlore.dev>
In-Reply-To: <329438@nixpkgs.nixlore.dev>
References: <329438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329438/commits/d6222caf769194191a5ef4ab6ab36e0bf970502f
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 0c5869db6b61..f89779d245d5 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -144,3 +144,6 @@ ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
 
 # mangal: format with nixfmt-rfc-style #328284
 3bb5e993cac3a6e1c3056d2bc9bf43eb2c7a5951
+
+# pico-sdk: switch to finalAttrs (#329438)
+8946018b0391ae594d167f1e58497b18de068968
