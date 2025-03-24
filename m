From: "Matic Rupnik" <m@r.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helm-sops: init at 20250205-1
Date: Mon, 24 Mar 2025 06:53:39 +0000
Message-ID: <392643.patch.efca6b2cab78@nixpkgs.nixlore.dev>
In-Reply-To: <392643@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643/commits/efca6b2cab78df87482051ca260b813b51d6d72f
X-GitHub-Login: mrupnikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm-sops/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helm-sops/package.nix b/pkgs/by-name/he/helm-sops/package.nix
index f8e502ee3952..32b517fb7709 100644
--- a/pkgs/by-name/he/helm-sops/package.nix
+++ b/pkgs/by-name/he/helm-sops/package.nix
@@ -27,7 +27,8 @@ buildGoModule rec {
   meta = with lib; {
     description = "A Helm plugin to encrypt secrets with SOPS";
     homepage = "https://github.com/camptocamp/helm-sops";
+    changelog = "https://github.com/camptocamp/helm-sops/releases/tag/${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ mrupnikm ];
+    maintainers = [ maintainers.mrupnikm ];
   };
 }
