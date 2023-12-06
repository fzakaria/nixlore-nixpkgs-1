From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certmgr-selfsigned: fix fetchpatch hash
Date: Wed, 06 Dec 2023 22:03:49 +0000
Message-ID: <272553.patch.4dd98693dafe@nixpkgs.nixlore.dev>
In-Reply-To: <272553@nixpkgs.nixlore.dev>
References: <272553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272553/commits/4dd98693dafe9b1c8e0eca30d06bf5e888820065
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/certmgr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/certmgr/default.nix b/pkgs/tools/security/certmgr/default.nix
index da62e7d0568e..271c4067b377 100644
--- a/pkgs/tools/security/certmgr/default.nix
+++ b/pkgs/tools/security/certmgr/default.nix
@@ -38,7 +38,7 @@ in
         # https://github.com/cloudflare/certmgr/pull/51
         name   = "cloudflare-certmgr-pull-51.patch";
         url    = "https://github.com/cloudflare/certmgr/compare/232e0adf8379db28ab74c46e0dd3eddb3cd8f2ea...55c595a4a2dc871726b3c8337469daf5597718a3.patch";
-        sha256 = "0jhsw159d2mgybvbbn6pmvj4yqr5cwcal5fjwkcn9m4f4zlb6qrs";
+        hash   = "sha256-0TEvUWH+ybtLiNxJAcpq7mThQzU6iQ1ykYVcikAyhVI=";
       })
     ];
   };
