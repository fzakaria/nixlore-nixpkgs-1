From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove spurious newline
Date: Sun, 02 Jun 2024 08:46:13 +0000
Message-ID: <316626.patch.0a99286c205c@nixpkgs.nixlore.dev>
In-Reply-To: <316626@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626/commits/0a99286c205c6325832fe8951d4aea244c7bc273
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/interoperability/cyclonedx.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
index 8ae7a267da1f..7a3dea3dbc2f 100644
--- a/doc/interoperability/cyclonedx.md
+++ b/doc/interoperability/cyclonedx.md
@@ -76,5 +76,4 @@ let
   };
 
 in methods.${fodProps.method} fodProps
-
 ```
