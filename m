From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mixRelease: commit what happysalada suggests
Date: Thu, 09 Nov 2023 06:15:57 +0000
Message-ID: <266397.patch.5d44b89fd7d5@nixpkgs.nixlore.dev>
In-Reply-To: <266397@nixpkgs.nixlore.dev>
References: <266397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266397/commits/5d44b89fd7d51a80c18d37da39533450f0bbeaed
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 729d67b7b5e6..e5b44bc5dcdb 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -32,7 +32,7 @@
   #
   # This assumes each dependency is built by buildMix or buildRebar3. Each
   # dependency needs to have a setup hook to add the lib path to $ERL_LIBS.
-  # This is how Mix find dependencies.
+  # This is how Mix finds dependencies.
 , mixNixDeps ? { }
 
 , elixir ? inputs.elixir
