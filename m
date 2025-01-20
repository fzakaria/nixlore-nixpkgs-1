From: "Kevin Ji" <1146876+kevinji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff: remove `--skip=added_package`
Date: Mon, 20 Jan 2025 19:30:53 +0000
Message-ID: <375367.patch.f8384dda1a8f@nixpkgs.nixlore.dev>
In-Reply-To: <375367@nixpkgs.nixlore.dev>
References: <375367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375367/commits/f8384dda1a8f0a10c19f379f5f3a1cda45ba330d
X-GitHub-Login: kevinji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruff/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index aa97ab3e2553..8c8c1859c746 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -60,7 +60,6 @@ rustPlatform.buildRustPackage rec {
   # According to the maintainers, those tests are from an experimental crate that isn't actually
   # used by ruff currently and can thus be safely skipped.
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--skip=added_package"
     "--skip=add_search_path"
     "--skip=changed_file"
     "--skip=changed_versions_file"
