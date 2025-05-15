From: "aMOPel" <36712072+aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] Update doc/languages-frameworks/javascript.section.md
Date: Thu, 15 May 2025 19:12:15 +0000
Message-ID: <407434.patch.c88d10c80678@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/c88d10c806788b46f69a1f63c1fa4e65087df0f4
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
---
 doc/languages-frameworks/javascript.section.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index d689c37aadb5..1d6cf2fb0edf 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -984,7 +984,12 @@ or the `name` attribute of the derivation.
 Related options:
 
 * `hostPlatform`: The [host platform](#ssec-cross-platform-parameters) the binary is built for. Defaults to `builtins.currentSystem`.
-Supported are `"x86_64-darwin", "aarch64-darwin", "x86_64-linux", "aarch64-linux"`.
+
+  Supported values:
+  - `"x86_64-darwin"`
+  - `"aarch64-darwin"`
+  - `"x86_64-linux"`
+  - `"aarch64-linux"`
 * `denoCompileFlags`: Flags passed to `deno compile`.
 * `binaryEntrypointPath`: If not `null`, create a binary using the specified path as the entrypoint,
 copy it to `$out/bin` in `installPhase`. It's prefixed by `denoWorkspacePath`, if using workspaces.
