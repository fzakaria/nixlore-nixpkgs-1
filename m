From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/default.nix: Update extend doc
Date: Thu, 23 Jan 2025 07:40:28 +0000
Message-ID: <376033.patch.55a11de1b047@nixpkgs.nixlore.dev>
In-Reply-To: <376033@nixpkgs.nixlore.dev>
References: <376033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376033/commits/55a11de1b0474788e59d6af6da77b858d7c582c1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Johannes Kirschbauer <hsjobeki+github@gmail.com>
---
 lib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index e77d053b8cc0..1557f33b5dd3 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -13,8 +13,13 @@ let
           /**
             Patch the Nixpkgs library
 
+            A function that applies patches onto the nixpkgs library.
+            Usage is discouraged for most scenarios.
+
+            :::{.note}
             The name `extends` is a bit misleading, as it doesn't actually extend the library, but rather patches it.
             It is merely a consequence of being implemented by `makeExtensible`.
+            :::
 
             # Inputs
 
