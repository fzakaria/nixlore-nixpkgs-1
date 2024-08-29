From: "flurie" <flurie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] fix deps hashes for linux
Date: Thu, 29 Aug 2024 20:49:38 +0000
Message-ID: <338264.patch.bd5023c4ea26@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264/commits/bd5023c4ea26c08d8e702ae9099e421e2f1e3654
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/bazel_7/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index d12218cdddb6..bcdfc9397192 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -243,9 +243,9 @@ let
       outputHashMode = "recursive";
       outputHash =
         if stdenv.hostPlatform.system == "x86_64-linux" then
-          "sha256-ugi2F0xTDVWDCYKknSk3dTbnI78WluDMq4QvlLWtCts="
+          "sha256-II5R2YjaIejcO4Topdcz1H268eplYsYrW2oLJHKEkYw="
         else if stdenv.hostPlatform.system == "aarch64-linux" then
-          "sha256-T7vVWLlRzhaWneKMgMdgjUpBwRuGZ9ZFtD2AQvH9krI="
+          "sha256-n8RMKf8OxJsEkcxLe7xZgMu9RyeU58NESFF9F0nLNC4="
         else if stdenv.hostPlatform.system == "aarch64-darwin" then
           "sha256-E6j31Sl+aGs6+Xdx+c0Xi6ryfYZ/ms5/HzIyc3QpMHY="
         else
