From: "Rafael Kraut" <14234815+RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mailpit: fix broken npmDepsHash (copy-paste mistake)
Date: Wed, 03 Jul 2024 10:58:09 +0000
Message-ID: <324302.patch.1be61601c7d7@nixpkgs.nixlore.dev>
In-Reply-To: <324302@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302/commits/1be61601c7d75cea9a63ab5c398e784d3e8f31be
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailpit/versions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailpit/versions.nix b/pkgs/servers/mail/mailpit/versions.nix
index f0348307b0c2..d04d36e80489 100644
--- a/pkgs/servers/mail/mailpit/versions.nix
+++ b/pkgs/servers/mail/mailpit/versions.nix
@@ -1,6 +1,6 @@
 {
   version = "1.15.1";
   hash = "sha256-5QEn4sEZgtoFrVonZsAtvzhEkxYGDEWwhJOxqwWQJTk=";
-  npmDepsHash = "sha256-5QEn4sEZgtoFrVonZsAtvzhEkxYGDEWwhJOxqwWQJTk=";
+  npmDepsHash = "sha256-5F68ia2V8mw4iPAjSoz0b8z1lplWtAg98BgDXYOmMKs=";
   vendorHash = "sha256-e2mlOwGDU5NlKZSstHMdTidSfhNeeY6cBgtW+W9nwV8=";
 }
