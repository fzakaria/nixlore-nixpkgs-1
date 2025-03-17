From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeezelite: 2.0.0.1518 -> 2.0.0.1524
Date: Mon, 17 Mar 2025 21:56:46 +0000
Message-ID: <390779.patch.7a2219efc16d@nixpkgs.nixlore.dev>
In-Reply-To: <390779@nixpkgs.nixlore.dev>
References: <390779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390779/commits/7a2219efc16dba2ce8475b258e183ef2b75d7c39
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squeezelite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/squeezelite/package.nix b/pkgs/by-name/sq/squeezelite/package.nix
index cc7ab1a65fe9..b2b403461222 100644
--- a/pkgs/by-name/sq/squeezelite/package.nix
+++ b/pkgs/by-name/sq/squeezelite/package.nix
@@ -40,13 +40,13 @@ stdenv.mkDerivation {
   pname = binName;
   # versions are specified in `squeezelite.h`
   # see https://github.com/ralph-irving/squeezelite/issues/29
-  version = "2.0.0.1518";
+  version = "2.0.0.1524";
 
   src = fetchFromGitHub {
     owner = "ralph-irving";
     repo = "squeezelite";
-    rev = "ed3c82052db4846e8e0da01c5bf8db130db00dee";
-    hash = "sha256-nxEsraKV5OPaeRuN2NRvxGtUb189ArP3blxSOMPD2II=";
+    rev = "db51a7b16934f41b72437394bf8114c3a85e0a91";
+    hash = "sha256-nPlIvyxhka4ANk74209RFW0Ok5eSZwKFDQw7AJO3qPs=";
   };
 
   buildInputs =
