From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: build with tsidp
Date: Sun, 19 Jan 2025 14:01:49 +0000
Message-ID: <375067.patch.b898dc0b8521@nixpkgs.nixlore.dev>
In-Reply-To: <375067@nixpkgs.nixlore.dev>
References: <375067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375067/commits/b898dc0b852159117cd9d93f273b41359bcae8b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index c9d688a99566..4b479bf170f3 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -55,6 +55,7 @@ buildGo123Module {
     "cmd/derper"
     "cmd/derpprobe"
     "cmd/tailscaled"
+    "cmd/tsidp"
   ];
 
   ldflags = [
