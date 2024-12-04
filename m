From: "Marlin Cremers" <marlinc@marlinc.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxinator: 3.3.2 -> 3.3.3
Date: Wed, 04 Dec 2024 21:22:10 +0000
Message-ID: <361879.patch.e6515d8e0e50@nixpkgs.nixlore.dev>
In-Reply-To: <361879@nixpkgs.nixlore.dev>
References: <361879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361879/commits/e6515d8e0e50e438736b68409579cf8c512c20d6
X-GitHub-Login: Marlinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxinator/package.nix b/pkgs/by-name/tm/tmuxinator/package.nix
index 596407b5b4b5..d853672fbacd 100644
--- a/pkgs/by-name/tm/tmuxinator/package.nix
+++ b/pkgs/by-name/tm/tmuxinator/package.nix
@@ -8,8 +8,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "tmuxinator";
-  version = "3.3.2";
-  source.sha256 = "sha256-q1VS4ChHVqIpHHO/fGANG5IjgwUfBT2VqT9WAkQeGh4=";
+  version = "3.3.3";
+  source.sha256 = "sha256-kT0S5I+x5qYKqMwSOQl1je1zfOPOj2KT8YvJc7jFp5A=";
 
   erubi = buildRubyGem rec {
     inherit ruby;
