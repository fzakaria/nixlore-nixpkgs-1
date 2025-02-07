From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sonarr: use json output in update script
Date: Fri, 07 Feb 2025 09:56:42 +0000
Message-ID: <380045.patch.16e717892acc@nixpkgs.nixlore.dev>
In-Reply-To: <380045@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045/commits/16e717892acca7f7782e46021e7c9af2c8d83464
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sonarr/update.py b/pkgs/by-name/so/sonarr/update.py
index aef98f3ab496..80dc8e5f7552 100644
--- a/pkgs/by-name/so/sonarr/update.py
+++ b/pkgs/by-name/so/sonarr/update.py
@@ -112,7 +112,7 @@ new_yarn_hash = nix_hash_to_sri(subprocess.run(
 
 package_dir = package_attrs["dir"]
 package_file_name = "package.nix"
-deps_file_name = "deps.nix"
+deps_file_name = "deps.json"
 
 # To update deps.nix, we copy the package to a temporary directory and run
 # passthru.fetch-deps script there.
