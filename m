From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brakeman: add meta.mainProgram
Date: Mon, 19 Feb 2024 12:25:03 +0000
Message-ID: <289955.patch.19831a29ee9e@nixpkgs.nixlore.dev>
In-Reply-To: <289955@nixpkgs.nixlore.dev>
References: <289955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289955/commits/19831a29ee9e1cf0df2fd74d9cff7ed2c79eaed0
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/brakeman/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/analysis/brakeman/default.nix b/pkgs/development/tools/analysis/brakeman/default.nix
index 72c4b1fbc3e3..86311a268662 100644
--- a/pkgs/development/tools/analysis/brakeman/default.nix
+++ b/pkgs/development/tools/analysis/brakeman/default.nix
@@ -14,5 +14,6 @@ bundlerApp rec {
     license = [ licenses.unfreeRedistributable ];
     platforms = ruby.meta.platforms;
     maintainers = [ maintainers.marsam ];
+    mainProgram = "brakeman";
   };
 }
