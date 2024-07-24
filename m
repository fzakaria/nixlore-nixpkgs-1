From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ollama: update `.git-blame-ignore-revs`
Date: Wed, 24 Jul 2024 02:46:52 +0000
Message-ID: <329561.patch.339d0cd68c51@nixpkgs.nixlore.dev>
In-Reply-To: <329561@nixpkgs.nixlore.dev>
References: <329561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329561/commits/339d0cd68c5135bf6dbde360b46570324f8e3685
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index e8d367705d3b..f6ffeb9b122a 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -150,3 +150,6 @@ ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
 
 # ollama: format with nixfmt-rfc-style (#329353)
 bdfde18037f8d9f9b641a4016c8ada4dc4cbf856
+
+# nixos/ollama: format with nixfmt-rfc-style (#329561)
+246d1ee533810ac1946d863bbd9de9b525818d56
