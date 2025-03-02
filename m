From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc/release-notes: mention xf86videointel has been fixed
Date: Sun, 02 Mar 2025 19:08:40 +0000
Message-ID: <386450.patch.1e306f31e316@nixpkgs.nixlore.dev>
In-Reply-To: <386450@nixpkgs.nixlore.dev>
References: <386450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386450/commits/1e306f31e316ccadc513e81474c04ccca7fa2c79
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index ee6dae616292..6d722fa98d25 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -233,6 +233,7 @@
 
 - The `intel` driver for the X server (`services.xserver.videoDrives = [ "intel" ]`) is no longer functional due to incompatibilities with the latest Mesa version.
   All users are strongly encouraged to switch to the generic `modesetting` driver (the default one) whenever possible, for more information see the manual chapter on [Intel Graphics](#sec-x11--graphics-cards-intel) and issue [#342763](https://github.com/NixOS/nixpkgs/issues/342763).
+  Edit: the issue has been fixed in [#386450](https://github.com/NixOS/nixpkgs/pull/386450).
 
 - The `(buildPythonPackage { ... }).override` and `(buildPythonPackage { ... }).overrideDerivation` attributes is now deprecated and removed in favour of `overridePythonAttrs` and `lib.overrideDerivation`.
   This change does not affect the override interface of most Python packages, as [`<pkg>.override`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-override) provided by `callPackage` shadows such a locally-defined `override` attribute.
