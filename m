From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.theano: remove from release-cuda
Date: Thu, 06 Feb 2025 06:37:30 +0000
Message-ID: <379768.patch.e0d45da20395@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768/commits/e0d45da20395d0f2a2d0173ccb142b82a1bda56f
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The theano package itself was originally removed in #313148.
---
 pkgs/top-level/release-cuda.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index aa3aa3a0f4ec..a33d799cf145 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -148,7 +148,6 @@ let
         tensorflow = linux;
         tensorflow-probability = linux;
         tesserocr = linux;
-        Theano = linux;
         tiny-cuda-nn = linux;
         torchaudio = linux;
         torch = linux;
