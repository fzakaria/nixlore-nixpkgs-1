From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stylistic fixups
Date: Thu, 19 Oct 2023 20:24:26 +0000
Message-ID: <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
In-Reply-To: <262137@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137/commits/8f9e7321f3123520d5150b3440995479f3b9cb56
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 484ebfe8dad3..1dfe25f02654 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -125,7 +125,7 @@ For example, if the failure is in the build phase, the following phases would be
 phases="${preConfigurePhases[*]:-} configurePhase ${preBuildPhases[*]:-} buildPhase" genericBuild
 ```
 
-Rerun a single phase as many times as necessary to examine the failure like so:
+Re-run a single phase as many times as necessary to examine the failure like so:
 
 ```bash
 phases="buildPhase" genericBuild
@@ -153,8 +153,8 @@ The following is a non-exhaustive list of such differences:
 - Output store paths are not writable, so the variables for outputs need to be overridden to writable paths.
 - Other environment variables may be inconsistent with a `nix-build` either due to `nix-shell`'s initialization script or due to the use of `nix-shell` without the `--pure` option.
 
-If the build fails differently inside the shell than in the sandbox, consider using [breakpointHook](#breakpointhook) and invoking a `nix-build` instead.
-The `--keep-failed` option for `nix-build` may also be useful to examine the build directory of a failed build.
+If the build fails differently inside the shell than in the sandbox, consider using [`breakpointHook`](#breakpointhook) and invoking `nix-build` instead.
+The [`--keep-failed`](https://nixos.org/manual/nix/unstable/command-ref/conf-file#opt--keep-failed) option for `nix-build` may also be useful to examine the build directory of a failed build.
 :::
 
 ## Tools provided by `stdenv` {#sec-tools-of-stdenv}
