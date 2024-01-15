From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mention types explicitly
Date: Mon, 15 Jan 2024 21:39:38 +0000
Message-ID: <281220.patch.6c7a483589dc@nixpkgs.nixlore.dev>
In-Reply-To: <281220@nixpkgs.nixlore.dev>
References: <281220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281220/commits/6c7a483589dc0a05d9112b62d8db48cb31602a02
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/README.md b/doc/README.md
index d99323ffe8f0..1ad0a08bf1bc 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -188,7 +188,8 @@ In that case, please open an issue about the particular documentation convention
   }
   ```
 
-- Use [definition lists](#definition-lists) to document function arguments, and the attributes of such arguments. For example:
+- Use [definition lists](#definition-lists) to document function arguments, and the attributes of such arguments as well as their [types](https://nixos.org/manual/nix/stable/language/values).
+  For example:
 
   ```markdown
   # pkgs.coolFunction
