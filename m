From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ollama: update `.git-blame-ignore-revs`
Date: Tue, 23 Jul 2024 08:17:31 +0000
Message-ID: <329353.patch.ea976cfbff25@nixpkgs.nixlore.dev>
In-Reply-To: <329353@nixpkgs.nixlore.dev>
References: <329353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329353/commits/ea976cfbff2586bb4c564d6a30e06777347ea997
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index f89779d245d5..e8d367705d3b 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -147,3 +147,6 @@ ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
 
 # pico-sdk: switch to finalAttrs (#329438)
 8946018b0391ae594d167f1e58497b18de068968
+
+# ollama: format with nixfmt-rfc-style (#329353)
+bdfde18037f8d9f9b641a4016c8ada4dc4cbf856
