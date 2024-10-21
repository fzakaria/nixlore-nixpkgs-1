From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mutmut: Refer to tag directly
Date: Mon, 21 Oct 2024 00:57:01 +0000
Message-ID: <350120.patch.e713e631a4d2@nixpkgs.nixlore.dev>
In-Reply-To: <350120@nixpkgs.nixlore.dev>
References: <350120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350120/commits/e713e631a4d24085a0c9bfc54afedff1605503b0
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid the possibility of an ambiguous reference.
---
 pkgs/by-name/mu/mutmut/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index af9ac958e7f1..f505a2c5f204 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -15,7 +15,7 @@ let
       src = fetchFromGitHub {
         repo = pname;
         owner = "boxed";
-        rev = version;
+        rev = "refs/tags/${version}";
         hash = "sha256-G+OL/9km2iUeZ1QCpU73CIWVWMexcs3r9RdCnAsESnY=";
       };
 
