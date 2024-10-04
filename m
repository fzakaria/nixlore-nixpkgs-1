From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] ios-webkit-debug-proxy: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:13 +0000
Message-ID: <346488.patch.567715dd40c2@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/567715dd40c257e5a92a06f217cd8c3074020782
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ios-webkit-debug-proxy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix b/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
index a968dd923196..416af017b6cd 100644
--- a/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
+++ b/pkgs/by-name/io/ios-webkit-debug-proxy/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       to MobileSafari and UIWebViews on real and simulated iOS devices.
     '';
     homepage = "https://github.com/google/ios-webkit-debug-proxy";
+    changelog = "https://github.com/google/ios-webkit-debug-proxy/releases/tag/${finalAttrs.src.rev}";
     license = licenses.bsd3;
     mainProgram = "ios_webkit_debug_proxy";
     maintainers = with maintainers; [
