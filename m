From: "dukzcry2" <165763341+dukzcry2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Passthrough dconf database for programs using buildFHSEnv
Date: Wed, 27 Nov 2024 14:52:03 +0000
Message-ID: <359595.patch.5388b2c2419e@nixpkgs.nixlore.dev>
In-Reply-To: <359595@nixpkgs.nixlore.dev>
References: <359595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359595/commits/5388b2c2419e52ccfb145f277bd7e9db7bae21e5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 8bf5aebeb516..aecea0dd0612 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -96,6 +96,7 @@ let
       "ssl/certs"
       "ca-certificates"
       "pki"
+      "dconf"
     ];
   in map (path: "/etc/${path}") files;
 
