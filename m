From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: Set meta.mainProgram
Date: Fri, 08 Dec 2023 18:56:23 +0000
Message-ID: <272976.patch.f58acfc56c54@nixpkgs.nixlore.dev>
In-Reply-To: <272976@nixpkgs.nixlore.dev>
References: <272976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272976/commits/f58acfc56c5454450ac7233869f183e7a32c22f3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/netlify-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index f6f403a66d6e..d5b06686a88d 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -14,4 +14,5 @@ in
     reconstructLock = true;
     passthru.tests.test = callPackage ./test.nix { };
     meta.maintainers = with lib.maintainers; [ roberth ];
+    meta.mainProgram = "netlify";
   }
