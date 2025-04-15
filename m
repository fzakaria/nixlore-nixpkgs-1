From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter329: 3.29.2 -> 3.29.3
Date: Tue, 15 Apr 2025 18:44:42 +0000
Message-ID: <398941.patch.015abda46d21@nixpkgs.nixlore.dev>
In-Reply-To: <398941@nixpkgs.nixlore.dev>
References: <398941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398941/commits/015abda46d215a45e4bed349815734aaaf4d859a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_29/data.json | 66 +++++++++----------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_29/data.json b/pkgs/development/compilers/flutter/versions/3_29/data.json
index dbf02881c6d9..a3c5323a3aef 100644
--- a/pkgs/development/compilers/flutter/versions/3_29/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_29/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "3.29.2",
-  "engineVersion": "18b71d647a292a980abb405ac7d16fe1f0b20434",
+  "version": "3.29.3",
+  "engineVersion": "cf56914b326edb0ccb123ffdc60f00060bd513fa",
   "engineSwiftShaderHash": "sha256-mRLCvhNkmHz7Rv6GzXkY7OB1opBSq+ATWZ466qZdgto=",
   "engineSwiftShaderRev": "2fa7e9b99ae4e70ea5ae2cc9c8d3afb43391384f",
   "channel": "stable",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-z/XGpAQg7lsvCnQKV5tDkjijb4SfcOCxfUATDLp2s7Q=",
-      "x86_64-linux": "sha256-z/XGpAQg7lsvCnQKV5tDkjijb4SfcOCxfUATDLp2s7Q="
+      "aarch64-linux": "sha256-3BIBG9z433CDsBqX1T6K2y5kUI5ZTqXBBXLoCrX/f2A=",
+      "x86_64-linux": "sha256-3BIBG9z433CDsBqX1T6K2y5kUI5ZTqXBBXLoCrX/f2A="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-zllQvfvtrfLjvJWpRbT6fG4dZWD41Jcv+HnninlwlEg=",
-      "x86_64-linux": "sha256-zllQvfvtrfLjvJWpRbT6fG4dZWD41Jcv+HnninlwlEg="
+      "aarch64-linux": "sha256-+4CswkW7+0gBcZKrLjugTIG5NWAxCB8y39iUxdND2I4=",
+      "x86_64-linux": "sha256-+4CswkW7+0gBcZKrLjugTIG5NWAxCB8y39iUxdND2I4="
     }
   },
   "dartVersion": "3.7.2",
@@ -21,13 +21,13 @@
     "x86_64-darwin": "sha256-liZz9Bj1RFH7vmEpdMiJ9/h3Yut/o0qEBvydq8dGdKs=",
     "aarch64-darwin": "sha256-544u8sIlQudxjBCSZlnQESLsOOdWp5h4lVTaY9P+pRQ="
   },
-  "flutterHash": "sha256-rHnHMpSiVhwed4TTt6nPrq0IthjXQanjQg/VDcT2Zqw=",
+  "flutterHash": "sha256-VWmKhxjerGKmw9fXhrRRVcKpUhefmJ2agRkIyWeAOO4=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-mmgqWZ8ooAh8a0jPzfH4Bh2naskZ+jpd7HuIxR0BlD0=",
-      "aarch64-linux": "sha256-sjtXJ9C33LmboGIInsINLgTg/Xlpj1Uul9eafQZmAiQ=",
-      "x86_64-darwin": "sha256-mmgqWZ8ooAh8a0jPzfH4Bh2naskZ+jpd7HuIxR0BlD0=",
-      "x86_64-linux": "sha256-sjtXJ9C33LmboGIInsINLgTg/Xlpj1Uul9eafQZmAiQ="
+      "aarch64-darwin": "sha256-xWeagoJGFkHKW0oT5FSJCy254qemp5jZq/zXpadOrVY=",
+      "aarch64-linux": "sha256-2z7PgRGqUlFQZHJ53EdDT4p5Vk6OT2BJKx2QwSF7/QI=",
+      "x86_64-darwin": "sha256-xWeagoJGFkHKW0oT5FSJCy254qemp5jZq/zXpadOrVY=",
+      "x86_64-linux": "sha256-2z7PgRGqUlFQZHJ53EdDT4p5Vk6OT2BJKx2QwSF7/QI="
     },
     "fuchsia": {
       "aarch64-darwin": "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk=",
@@ -36,38 +36,38 @@
       "x86_64-linux": "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk="
     },
     "ios": {
-      "aarch64-darwin": "sha256-P/B4DEwpCcQaoxCjUZ39J9ygwPg3e9aizHsKoZWcfms=",
-      "aarch64-linux": "sha256-P/B4DEwpCcQaoxCjUZ39J9ygwPg3e9aizHsKoZWcfms=",
-      "x86_64-darwin": "sha256-P/B4DEwpCcQaoxCjUZ39J9ygwPg3e9aizHsKoZWcfms=",
-      "x86_64-linux": "sha256-P/B4DEwpCcQaoxCjUZ39J9ygwPg3e9aizHsKoZWcfms="
+      "aarch64-darwin": "sha256-mKrkm+Sio/SUPoivJNh+Kg4iZ6o/7P2Wsqi1ys5i6/k=",
+      "aarch64-linux": "sha256-mKrkm+Sio/SUPoivJNh+Kg4iZ6o/7P2Wsqi1ys5i6/k=",
+      "x86_64-darwin": "sha256-mKrkm+Sio/SUPoivJNh+Kg4iZ6o/7P2Wsqi1ys5i6/k=",
+      "x86_64-linux": "sha256-mKrkm+Sio/SUPoivJNh+Kg4iZ6o/7P2Wsqi1ys5i6/k="
     },
     "linux": {
-      "aarch64-darwin": "sha256-CXFsXdsit2L2Op2Tj3EbQYNc/GZacEdg/VPqkd13tXU=",
-      "aarch64-linux": "sha256-CXFsXdsit2L2Op2Tj3EbQYNc/GZacEdg/VPqkd13tXU=",
-      "x86_64-darwin": "sha256-KB/t+SZ7JEWdCbYVtRBzDThvrBnKpcy4JIU/9bXnFX8=",
-      "x86_64-linux": "sha256-KB/t+SZ7JEWdCbYVtRBzDThvrBnKpcy4JIU/9bXnFX8="
+      "aarch64-darwin": "sha256-W8usesonlRBxd5CFQyQAyVfx4yMkd2UcZWbhVlB8Jwc=",
+      "aarch64-linux": "sha256-W8usesonlRBxd5CFQyQAyVfx4yMkd2UcZWbhVlB8Jwc=",
+      "x86_64-darwin": "sha256-RxNVQpRR4EWbK0WD+d6tZbweW3QE7Z3fipKFpf4YyG8=",
+      "x86_64-linux": "sha256-RxNVQpRR4EWbK0WD+d6tZbweW3QE7Z3fipKFpf4YyG8="
     },
     "macos": {
-      "aarch64-darwin": "sha256-yi2JQBLMqWWEVWREY9xD0YMiH8Kv3PZbGSktkBLDqzY=",
-      "aarch64-linux": "sha256-yi2JQBLMqWWEVWREY9xD0YMiH8Kv3PZbGSktkBLDqzY=",
-      "x86_64-darwin": "sha256-yi2JQBLMqWWEVWREY9xD0YMiH8Kv3PZbGSktkBLDqzY=",
-      "x86_64-linux": "sha256-yi2JQBLMqWWEVWREY9xD0YMiH8Kv3PZbGSktkBLDqzY="
+      "aarch64-darwin": "sha256-WGm1+0IY5FMyXt5TSXcwrEw/u72lmc+2H7NR66uvxrE=",
+      "aarch64-linux": "sha256-WGm1+0IY5FMyXt5TSXcwrEw/u72lmc+2H7NR66uvxrE=",
+      "x86_64-darwin": "sha256-WGm1+0IY5FMyXt5TSXcwrEw/u72lmc+2H7NR66uvxrE=",
+      "x86_64-linux": "sha256-WGm1+0IY5FMyXt5TSXcwrEw/u72lmc+2H7NR66uvxrE="
     },
     "universal": {
-      "aarch64-darwin": "sha256-ly86Bj2cwPPWSpoJQieoebBVqrPpaU0+vAeSwEKWP40=",
-      "aarch64-linux": "sha256-xvV9OuucGX38h0lu05Jd+fzuqihX8fWgvXLXQjhynJg=",
-      "x86_64-darwin": "sha256-zJC1FYWoVVxzINty1uyZq7XjWqClHdBfYDIgM0cGtX8=",
-      "x86_64-linux": "sha256-iTDrIiiOawWf6ciFHmUwciRv3MXdOrRkueJq7pSAdYo="
+      "aarch64-darwin": "sha256-MxtHKccpQfurtKumtp00CRqB/riU5+wiHsuUh4sCXVY=",
+      "aarch64-linux": "sha256-w2onIP0zkg8N/vsnC9DKCrG4iIUvRiBhbHvSJYzW/fQ=",
+      "x86_64-darwin": "sha256-vq4/tCBQQtmJarcnrrL+saCUKS/xCoFHmKAxBSn1edI=",
+      "x86_64-linux": "sha256-TglGaiwmbxCYJ6bk1zJwhIYlPf3+VVTO5zCMpzyu/JY="
     },
     "web": {
-      "aarch64-darwin": "sha256-l54FJrths/m1chjSeKMoPhcuntnjSXR96jNHj87e980=",
-      "aarch64-linux": "sha256-l54FJrths/m1chjSeKMoPhcuntnjSXR96jNHj87e980=",
-      "x86_64-darwin": "sha256-l54FJrths/m1chjSeKMoPhcuntnjSXR96jNHj87e980=",
-      "x86_64-linux": "sha256-l54FJrths/m1chjSeKMoPhcuntnjSXR96jNHj87e980="
+      "aarch64-darwin": "sha256-yN5ElLmpNG71yY9Egye8uXgHwiL8xRwNCkczElLf27Q=",
+      "aarch64-linux": "sha256-yN5ElLmpNG71yY9Egye8uXgHwiL8xRwNCkczElLf27Q=",
+      "x86_64-darwin": "sha256-yN5ElLmpNG71yY9Egye8uXgHwiL8xRwNCkczElLf27Q=",
+      "x86_64-linux": "sha256-yN5ElLmpNG71yY9Egye8uXgHwiL8xRwNCkczElLf27Q="
     },
     "windows": {
-      "x86_64-darwin": "sha256-oaKE+kbnItsKy6fw8D7K5DLPIcDgD5vG3kht7l4QBgM=",
-      "x86_64-linux": "sha256-oaKE+kbnItsKy6fw8D7K5DLPIcDgD5vG3kht7l4QBgM="
+      "x86_64-darwin": "sha256-l9rG2aRTrN26QFnLvbeGiUvMz8+faCo3byIbz33DWpY=",
+      "x86_64-linux": "sha256-l9rG2aRTrN26QFnLvbeGiUvMz8+faCo3byIbz33DWpY="
     }
   },
   "pubspecLock": {
