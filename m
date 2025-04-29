From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.inspect.patterns.isEfi: add loongarch
Date: Tue, 29 Apr 2025 14:51:16 +0000
Message-ID: <402843.patch.06bb544356a6@nixpkgs.nixlore.dev>
In-Reply-To: <402843@nixpkgs.nixlore.dev>
References: <402843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402843/commits/06bb544356a65cbd97873cecbc02dfe41a1fd368
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 58654a49e008..82fd289e075c 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -416,6 +416,11 @@ rec {
           family = "x86";
         };
       }
+      {
+        cpu = {
+          family = "loongarch";
+        };
+      }
     ];
 
     isElf = {
