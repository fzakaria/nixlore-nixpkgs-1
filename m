From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang: disable wxSupport by default
Date: Thu, 21 Nov 2024 13:00:26 +0000
Message-ID: <357895.patch.78aeef5c3953@nixpkgs.nixlore.dev>
In-Reply-To: <357895@nixpkgs.nixlore.dev>
References: <357895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357895/commits/78aeef5c3953da946bee6f76fd73ecd8fd2a2073
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 2b363d4a06e6..8f924f6fceb8 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -22,7 +22,7 @@
 , ex_doc ? null
 , parallelBuild ? false
 , systemd
-, wxSupport ? true
+, wxSupport ? false
 , ex_docSupport ? false
 , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd # systemd support in epmd
   # updateScript deps
