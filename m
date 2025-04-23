From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] SDL2_classic_ttf: init at 2.24.0
Date: Wed, 23 Apr 2025 19:17:16 +0000
Message-ID: <401206.patch.1c96fce7c67e@nixpkgs.nixlore.dev>
In-Reply-To: <401206@nixpkgs.nixlore.dev>
References: <401206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401206/commits/1c96fce7c67e0ca2d34c2cd755931b88813de2cf
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_classic_ttf/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/sd/SDL2_classic_ttf/package.nix

diff --git a/pkgs/by-name/sd/SDL2_classic_ttf/package.nix b/pkgs/by-name/sd/SDL2_classic_ttf/package.nix
new file mode 100644
index 000000000000..9190cfc7953e
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2_classic_ttf/package.nix
@@ -0,0 +1,11 @@
+{
+  SDL2_ttf,
+  SDL2_classic,
+}:
+
+(SDL2_ttf.override {
+  SDL2 = SDL2_classic;
+}).overrideAttrs
+  {
+    pname = "SDL2_classic_ttf";
+  }
