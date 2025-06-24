From: "steinuil" <steenuil.owl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: fix gcloud alpha/beta commands
Date: Tue, 24 Jun 2025 20:20:38 +0000
Message-ID: <419676.patch.cdd4e5b4f8aa@nixpkgs.nixlore.dev>
In-Reply-To: <419676@nixpkgs.nixlore.dev>
References: <419676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419676/commits/cdd4e5b4f8aacff5120b8f6704f2b12dbd7ff7fe
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index c9322945a596..33a5e9a92dbb 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -47,6 +47,7 @@ let
       pyopenssl
       crcmod
       numpy
+      grpcio
     ]
     ++ lib.optional (with-gce) google-compute-engine
   );
