From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stalwart-mail: Add pandapip1 as maintainer
Date: Sat, 05 Oct 2024 01:03:02 +0000
Message-ID: <346555.patch.79e23450e0f7@nixpkgs.nixlore.dev>
In-Reply-To: <346555@nixpkgs.nixlore.dev>
References: <346555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346555/commits/79e23450e0f78ec9041d07f1bca2a5e2360541e3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index e0acc4f1d6a1..e77b69093b94 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -162,6 +162,7 @@ rustPlatform.buildRustPackage {
       happysalada
       onny
       oddlama
+      pandapip1
     ];
   };
 }
