From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssh: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:36:59 +0000
Message-ID: <598073.patch.4ddea98e38cb@nixpkgs.nixlore.dev>
In-Reply-To: <598073@nixpkgs.nixlore.dev>
References: <598073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598073/commits/4ddea98e38cbfab7f075b62f4a0c7f871366c6f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205193659.AQICcOPYEufWIxiKqK8dwxyTdRgFKGNJINp-FcTQxVw@z>

---
 pkgs/tools/networking/openssh/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d439dba5f2b0..10a4820140f7 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -285,6 +285,8 @@ stdenv.mkDerivation (finalAttrs: {
       };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Implementation of the SSH protocol${extraDesc}";
     homepage = "https://www.openssh.com/";
