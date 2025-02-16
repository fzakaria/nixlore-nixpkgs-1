From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam*: add beam team as code owners
Date: Sun, 16 Feb 2025 23:32:03 +0000
Message-ID: <382689.patch.f61923eca6a4@nixpkgs.nixlore.dev>
In-Reply-To: <382689@nixpkgs.nixlore.dev>
References: <382689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382689/commits/f61923eca6a440bdf1bc7219e764a09ff6b5152b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index c64ef4208e30..170bc964a3a7 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -443,3 +443,9 @@ pkgs/by-name/lx/lxc*                    @adamcstephens
 /pkgs/by-name/ap/apple-sdk                     @NixOS/darwin-core
 /pkgs/os-specific/darwin/apple-source-releases @NixOS/darwin-core
 /pkgs/stdenv/darwin                            @NixOS/darwin-core
+
+# BEAM
+pkgs/development/beam-modules/          @NixOS/beam
+pkgs/development/interpreters/erlang/   @NixOS/beam
+pkgs/development/interpreters/elixir/   @NixOS/beam
+pkgs/development/interpreters/lfe/      @NixOS/beam
