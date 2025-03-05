From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs: write down that meta should be last
Date: Wed, 05 Mar 2025 01:50:19 +0000
Message-ID: <387149.patch.9594b53ce8ba@nixpkgs.nixlore.dev>
In-Reply-To: <387149@nixpkgs.nixlore.dev>
References: <387149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387149/commits/9594b53ce8ba74e57997b5b95ed33d13192562b3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index 5771f7e1adbd..59cc84468546 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -400,6 +400,8 @@ If there is only one version of a package, its Nix expression should be named (e
 
 ## Meta attributes
 
+The `meta` attribute set should always be placed last in the derivativion and any other "meta"-like attribute sets like `passthru` should be written before it.
+
 * `meta.description` must:
   * Be short, just one sentence.
   * Be capitalized.
