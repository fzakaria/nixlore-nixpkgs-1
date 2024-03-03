From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: init at 0.2.2
Date: Sun, 03 Mar 2024 12:06:32 +0000
Message-ID: <292581.c1975138543@nixpkgs.nixlore.dev>
In-Reply-To: <292581@nixpkgs.nixlore.dev>
References: <292581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292581#issuecomment-1975138543
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR to init at 0.2.1 (just released).

```diff
diff --git a/pkgs/by-name/se/seabird/package.nix b/pkgs/by-name/se/seabird/package.nix
index a3fab66d59f4..fcf5175e3aeb 100644
--- a/pkgs/by-name/se/seabird/package.nix
+++ b/pkgs/by-name/se/seabird/package.nix
@@ -15,16 +15,16 @@
 
 buildGo122Module rec {
   pname = "seabird";
-  version = "0.1.2";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "getseabird";
     repo = "seabird";
     rev = "v${version}";
-    hash = "sha256-jPdAKdRHdtxCzgv5nIf3FUyGS+0tOz8idg2B19uX5cg=";
+    hash = "sha256-wEZS5wOiSaCJ5jEx5tfp6QxY0SgwP5e7MV+iqekHmPY=";
   };
 
-  vendorHash = "sha256-n/KQAThQ8aft5dlHefMZxK2/EUnfXXJfynqHNiBZrnE=";
+  vendorHash = "sha256-z9l6g5NkAErRQo8oiqwKG9ssm8K2S+eSZBD0w4kO3kc=";
 
   nativeBuildInputs = [
     copyDesktopItems
```

@OmnipotentEntity @valentin-ricard Would you be kind enough to test this again? Thanks!
