From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/15]_perf=5Fdata=5Fconverter:_`sha256`_=E2=86=92_`hash?= =?utf-8?q?`?=
Date: Sun, 15 Sep 2024 13:40:07 +0000
Message-ID: <342072.patch.f9d60a4751ab@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072/commits/f9d60a4751ab0a773d75dd7d676d4a4e3b359d9b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perf_data_converter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index 217640f2fbff..827be3d7d242 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -26,7 +26,7 @@ buildBazelPackage rec {
   ];
 
   fetchAttrs = {
-    sha256 = "sha256-Qm6Ng9cXvKx043P7qyNHyyMvdGK9aNarX1ZKeCp3mgY=";
+    hash = "sha256-Qm6Ng9cXvKx043P7qyNHyyMvdGK9aNarX1ZKeCp3mgY=";
   };
 
   nativeBuildInputs = [ jdk ];
