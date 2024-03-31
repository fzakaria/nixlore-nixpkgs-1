From: =?utf-8?q?Janne_He=C3=9F?= <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/aliases.nix
Date: Sun, 31 Mar 2024 13:02:13 +0000
Message-ID: <300468.patch.69752c4d5b43@nixpkgs.nixlore.dev>
In-Reply-To: <300468@nixpkgs.nixlore.dev>
References: <300468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300468/commits/69752c4d5b433d20ddbf934ab9138b0ec3a369c5
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3fb0a9178b38..f6c1c7cfc043 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -845,7 +845,7 @@ mapAliases ({
   nix_2_4 = nixVersions.nix_2_4;
   nix_2_5 = nixVersions.nix_2_5;
   nix_2_6 = nixVersions.nix_2_6;
-  nixfmt = lib.warn "nixfmt was renamed to nixfmt-classic. The nixfmt attribute will be used for the new RFC 166-style formatter in the future." nixfmt-classic; # Added 2024-03-31
+  nixfmt = lib.warn "nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style" nixfmt-classic; # Added 2024-03-31
   nixops = throw "'nixops' has been removed. Please use 'nixops_unstable_minimal' for the time being. E.g. nixops_unstable_minimal.withPlugins (ps: [ ps.nixops-gce ])"; # Added 2023-10-26
   nixopsUnstable = nixops_unstable; # Added 2022-03-03
 
