From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: refactor meta section part 2
Date: Mon, 23 Jun 2025 02:15:01 +0000
Message-ID: <419146.patch.33c8949e5f04@nixpkgs.nixlore.dev>
In-Reply-To: <419146@nixpkgs.nixlore.dev>
References: <419146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419146/commits/33c8949e5f0404e6181364bfc5e5eb03e4efc704
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adapta-gtk-theme: remove maintainers.

Co-authored-by: Shawn8901 <shawn8901@googlemail.com>
---
 pkgs/by-name/_0/_0x/package.nix                    |  6 +++---
 pkgs/by-name/_2/_2048-in-terminal/package.nix      |  6 +++---
 pkgs/by-name/_2/_20kly/package.nix                 |  6 +++---
 pkgs/by-name/_3/_3mux/package.nix                  |  8 ++++----
 pkgs/by-name/_4/_4d-minesweeper/package.nix        |  8 ++++----
 pkgs/by-name/_4/_4ti2/package.nix                  |  8 ++++----
 pkgs/by-name/_7/_7kaa/package.nix                  |  8 ++++----
 pkgs/by-name/_9/_9menu/package.nix                 |  6 +++---
 pkgs/by-name/_9/_9ptls/package.nix                 |  8 ++++----
 pkgs/by-name/a2/a2jmidid/package.nix               |  6 +++---
 pkgs/by-name/a2/a2ps/package.nix                   |  8 ++++----
 pkgs/by-name/aa/aaa/package.nix                    |  6 +++---
 pkgs/by-name/aa/aacgain/package.nix                |  8 ++++----
 pkgs/by-name/aa/aaphoto/package.nix                |  8 ++++----
 pkgs/by-name/aa/aardvark-dns/package.nix           |  8 ++++----
 pkgs/by-name/aa/aaxtomp3/package.nix               |  6 +++---
 pkgs/by-name/ab/ab-av1/package.nix                 |  6 +++---
 pkgs/by-name/ab/abaddon/package.nix                |  6 +++---
 pkgs/by-name/ab/abbaye-des-morts/package.nix       |  6 +++---
 pkgs/by-name/ab/abbreviate/package.nix             |  6 +++---
 pkgs/by-name/ab/abc-verifier/package.nix           |  8 ++++----
 pkgs/by-name/ab/abcm2ps/package.nix                |  8 ++++----
 pkgs/by-name/ab/abduco/package.nix                 |  8 ++++----
 pkgs/by-name/ab/abi-compliance-checker/package.nix |  8 ++++----
 pkgs/by-name/ab/abi-dumper/package.nix             |  8 ++++----
 pkgs/by-name/ab/abiword/package.nix                |  8 ++++----
 pkgs/by-name/ab/abootimg/package.nix               |  8 ++++----
 pkgs/by-name/ab/abracadabra/package.nix            |  8 ++++----
 pkgs/by-name/ac/acc/package.nix                    |  8 ++++----
 pkgs/by-name/ac/accelergy/package.nix              |  6 +++---
 pkgs/by-name/ac/accountsservice/package.nix        | 10 +++++-----
 pkgs/by-name/ac/acct/package.nix                   |  8 ++++----
 pkgs/by-name/ac/accuraterip-checksum/package.nix   |  8 ++++----
 pkgs/by-name/ac/ace/package.nix                    |  8 ++++----
 pkgs/by-name/ac/acgtk/package.nix                  |  6 +++---
 pkgs/by-name/ac/acltoolkit/package.nix             |  6 +++---
 pkgs/by-name/ac/acme/package.nix                   |  8 ++++----
 pkgs/by-name/ac/actkbd/package.nix                 |  6 +++---
 pkgs/by-name/ad/ad-ldap-enum/package.nix           |  6 +++---
 pkgs/by-name/ad/ad-miner/package.nix               |  6 +++---
 pkgs/by-name/ad/adafruit-ampy/package.nix          |  6 +++---
 pkgs/by-name/ad/adapta-backgrounds/package.nix     |  8 ++++----
 pkgs/by-name/ad/adapta-gtk-theme/package.nix       |  8 ++++----
 pkgs/by-name/ad/adaptivecpp/package.nix            |  6 +++---
 pkgs/by-name/ad/adcskiller/package.nix             |  6 +++---
 pkgs/by-name/ad/addic7ed-cli/package.nix           |  8 ++++----
 pkgs/by-name/ad/addlicense/package.nix             |  6 +++---
 47 files changed, 168 insertions(+), 168 deletions(-)

diff --git a/pkgs/by-name/_0/_0x/package.nix b/pkgs/by-name/_0/_0x/package.nix
index 27f5baebb2d9..33484becf7fd 100644
--- a/pkgs/by-name/_0/_0x/package.nix
+++ b/pkgs/by-name/_0/_0x/package.nix
@@ -23,11 +23,11 @@ rustPlatform.buildRustPackage {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/mcy/0x";
     description = "Colorful, configurable xxd";
     mainProgram = "0x";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/_2/_2048-in-terminal/package.nix b/pkgs/by-name/_2/_2048-in-terminal/package.nix
index c27a4640c850..3fca3f4b70b4 100644
--- a/pkgs/by-name/_2/_2048-in-terminal/package.nix
+++ b/pkgs/by-name/_2/_2048-in-terminal/package.nix
@@ -27,11 +27,11 @@ stdenv.mkDerivation rec {
   '';
   installFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     inherit (src.meta) homepage;
     description = "Animated console version of the 2048 game";
     mainProgram = "2048-in-terminal";
-    license = licenses.mit;
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/_2/_20kly/package.nix b/pkgs/by-name/_2/_20kly/package.nix
index 56cbe0f02fb9..ed0c204fc799 100644
--- a/pkgs/by-name/_2/_20kly/package.nix
+++ b/pkgs/by-name/_2/_20kly/package.nix
@@ -38,11 +38,11 @@ python3Packages.buildPythonApplication rec {
     install -Dm755 lightyears "$out/bin/lightyears"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Steampunk-themed strategy game where you have to manage a steam supply network";
     mainProgram = "lightyears";
     homepage = "http://jwhitham.org.uk/20kly/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ fgaz ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fgaz ];
   };
 }
diff --git a/pkgs/by-name/_3/_3mux/package.nix b/pkgs/by-name/_3/_3mux/package.nix
index 0364e9bd6968..5cfa1e35001a 100644
--- a/pkgs/by-name/_3/_3mux/package.nix
+++ b/pkgs/by-name/_3/_3mux/package.nix
@@ -50,7 +50,7 @@ buildGoModule rec {
     wrapProgram $out/bin/3mux --prefix PATH : $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Terminal multiplexer inspired by i3";
     mainProgram = "3mux";
     longDescription = ''
@@ -58,11 +58,11 @@ buildGoModule rec {
       mouse-controlled scrollback, and i3-like keybindings
     '';
     homepage = "https://github.com/aaronjanse/3mux";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       aaronjanse
       Br1ght0ne
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index a20d776806a4..e931445920c9 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -79,12 +79,12 @@ stdenv.mkDerivation {
   dontFixup = true;
   dontStrip = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/gapophustu/4D-Minesweeper";
     description = "4D Minesweeper game written in Godot";
-    license = licenses.mpl20;
-    platforms = platforms.linux;
-    maintainers = [ ];
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "4d-minesweeper";
   };
 }
diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
index a3fb67e8888c..48e6928fe25c 100644
--- a/pkgs/by-name/_4/_4ti2/package.nix
+++ b/pkgs/by-name/_4/_4ti2/package.nix
@@ -29,11 +29,11 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "install-exec" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://4ti2.github.io/";
     description = "Software package for algebraic, geometric and combinatorial problems on linear spaces";
-    license = with licenses; [ gpl2Plus ];
-    maintainers = with maintainers; [ ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/_7/_7kaa/package.nix b/pkgs/by-name/_7/_7kaa/package.nix
index 53e60276b3f5..ad9c3b0efc91 100644
--- a/pkgs/by-name/_7/_7kaa/package.nix
+++ b/pkgs/by-name/_7/_7kaa/package.nix
@@ -79,11 +79,11 @@ gccStdenv.mkDerivation (finalAttrs: {
 
   # Multiplayer is auto-disabled for non-x86 system
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.7kfans.com";
     description = "GPL release of the Seven Kingdoms with multiplayer (available only on x86 platforms)";
-    license = licenses.gpl2Only;
-    platforms = platforms.x86_64 ++ platforms.aarch64;
-    maintainers = with maintainers; [ _1000101 ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.x86_64 ++ lib.platforms.aarch64;
+    maintainers = with lib.maintainers; [ _1000101 ];
   };
 })
diff --git a/pkgs/by-name/_9/_9menu/package.nix b/pkgs/by-name/_9/_9menu/package.nix
index 4c338160b98b..2329c41eaac7 100644
--- a/pkgs/by-name/_9/_9menu/package.nix
+++ b/pkgs/by-name/_9/_9menu/package.nix
@@ -30,12 +30,12 @@ stdenv.mkDerivation {
     libXext
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/arnoldrobbins/9menu";
     description = "Simple X11 menu program for running commands";
     mainProgram = "9menu";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
     platforms = libX11.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/_9/_9ptls/package.nix b/pkgs/by-name/_9/_9ptls/package.nix
index 0c34dd53e314..9434035f64e7 100644
--- a/pkgs/by-name/_9/_9ptls/package.nix
+++ b/pkgs/by-name/_9/_9ptls/package.nix
@@ -17,16 +17,16 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   installTargets = "mount.9ptls.install";
 
-  meta = with lib; {
+  meta = {
     description = "mount.9ptls mount helper";
     longDescription = ''
       mount.9ptls wraps the v9fs mount type in a dp9ik authenticated
       tls tunnel using tlsclient.
     '';
     homepage = "https://git.sr.ht/~moody/tlsclient";
-    license = licenses.mit;
-    maintainers = with maintainers; [ moody ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moody ];
     mainProgram = "mount.9ptls";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/a2/a2jmidid/package.nix b/pkgs/by-name/a2/a2jmidid/package.nix
index 10b2fa3fe9b2..2812ad10733c 100644
--- a/pkgs/by-name/a2/a2jmidid/package.nix
+++ b/pkgs/by-name/a2/a2jmidid/package.nix
@@ -50,11 +50,11 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Daemon for exposing legacy ALSA sequencer applications in JACK MIDI system";
     homepage = "https://a2jmidid.ladish.org/";
-    license = licenses.gpl2Only;
-    maintainers = [ ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
diff --git a/pkgs/by-name/a2/a2ps/package.nix b/pkgs/by-name/a2/a2ps/package.nix
index bb4ba7c4df32..861798968986 100644
--- a/pkgs/by-name/a2/a2ps/package.nix
+++ b/pkgs/by-name/a2/a2ps/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  meta = with lib; {
+  meta = {
     description = "Anything to PostScript converter and pretty-printer";
     longDescription = ''
       GNU a2ps converts files into PostScript for printing or viewing. It uses a nice default format,
@@ -50,8 +50,8 @@ stdenv.mkDerivation rec {
       well as pretty printing for a wide range of programming languages.
     '';
     homepage = "https://www.gnu.org/software/a2ps/";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.bennofs ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ bennofs ];
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/aa/aaa/package.nix b/pkgs/by-name/aa/aaa/package.nix
index 6a763316eca7..2b2abefd40d3 100644
--- a/pkgs/by-name/aa/aaa/package.nix
+++ b/pkgs/by-name/aa/aaa/package.nix
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-CHX+Ugy4ND36cpxNEFpnqid6ALHMPXmfXi+D4aktPRk=";
 
-  meta = with lib; {
+  meta = {
     description = "Terminal viewer for 3a format";
     homepage = "https://github.com/DomesticMoth/aaa";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ asciimoth ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ asciimoth ];
     mainProgram = "aaa";
   };
 }
diff --git a/pkgs/by-name/aa/aacgain/package.nix b/pkgs/by-name/aa/aacgain/package.nix
index c91bbbe3f3f8..103ff1bd5d5d 100644
--- a/pkgs/by-name/aa/aacgain/package.nix
+++ b/pkgs/by-name/aa/aacgain/package.nix
@@ -29,12 +29,12 @@ stdenv.mkDerivation {
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=narrowing";
 
-  meta = with lib; {
+  meta = {
     description = "ReplayGain for AAC files";
     homepage = "https://github.com/dgilman/aacgain";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.robbinch ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ robbinch ];
     mainProgram = "aacgain";
   };
 }
diff --git a/pkgs/by-name/aa/aaphoto/package.nix b/pkgs/by-name/aa/aaphoto/package.nix
index 23805f10eadf..1f32649b6d2a 100644
--- a/pkgs/by-name/aa/aaphoto/package.nix
+++ b/pkgs/by-name/aa/aaphoto/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     install -Dm644 NEWS README REMARKS TODO -t $out/share/doc/${pname}
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/log69/aaphoto";
     description = "Free and open source automatic photo adjusting software";
     longDescription = ''
@@ -48,9 +48,9 @@ stdenv.mkDerivation rec {
       don't intend to spend a lot of time with manually correcting the images
       one-by-one.
     '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.unix;
     mainProgram = "aaphoto";
   };
 }
diff --git a/pkgs/by-name/aa/aardvark-dns/package.nix b/pkgs/by-name/aa/aardvark-dns/package.nix
index d28bbf2db3f7..473a0d0bb0c7 100644
--- a/pkgs/by-name/aa/aardvark-dns/package.nix
+++ b/pkgs/by-name/aa/aardvark-dns/package.nix
@@ -21,13 +21,13 @@ rustPlatform.buildRustPackage rec {
 
   passthru.tests = { inherit (nixosTests) podman; };
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/containers/aardvark-dns/releases/tag/${src.rev}";
     description = "Authoritative dns server for A/AAAA container records";
     homepage = "https://github.com/containers/aardvark-dns";
-    license = licenses.asl20;
-    teams = [ teams.podman ];
-    platforms = platforms.linux;
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ podman ];
+    platforms = lib.platforms.linux;
     mainProgram = "aardvark-dns";
   };
 }
diff --git a/pkgs/by-name/aa/aaxtomp3/package.nix b/pkgs/by-name/aa/aaxtomp3/package.nix
index b2ffb9bb3697..5dcbf4e97838 100644
--- a/pkgs/by-name/aa/aaxtomp3/package.nix
+++ b/pkgs/by-name/aa/aaxtomp3/package.nix
@@ -70,10 +70,10 @@ resholve.mkDerivation rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Convert Audible's .aax filetype to MP3, FLAC, M4A, or OPUS";
     homepage = "https://krumpetpirate.github.io/AAXtoMP3";
-    license = licenses.wtfpl;
-    maintainers = with maintainers; [ urandom ];
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ urandom ];
   };
 }
diff --git a/pkgs/by-name/ab/ab-av1/package.nix b/pkgs/by-name/ab/ab-av1/package.nix
index dc9c6ffb8a59..c94dda440636 100644
--- a/pkgs/by-name/ab/ab-av1/package.nix
+++ b/pkgs/by-name/ab/ab-av1/package.nix
@@ -29,12 +29,12 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/ab-av1 print-completions zsh)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "AV1 re-encoding using ffmpeg, svt-av1 & vmaf";
     homepage = "https://github.com/alexheretic/ab-av1";
     changelog = "https://github.com/alexheretic/ab-av1/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "ab-av1";
   };
 }
diff --git a/pkgs/by-name/ab/abaddon/package.nix b/pkgs/by-name/ab/abaddon/package.nix
index e8ae2679bcc1..400f21b2d04b 100644
--- a/pkgs/by-name/ab/abaddon/package.nix
+++ b/pkgs/by-name/ab/abaddon/package.nix
@@ -87,12 +87,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Discord client reimplementation, written in C++";
     mainProgram = "abaddon";
     homepage = "https://github.com/uowuo/abaddon";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ genericnerdyusername ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ genericnerdyusername ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ab/abbaye-des-morts/package.nix b/pkgs/by-name/ab/abbaye-des-morts/package.nix
index a2908ed9e502..1c631b0adac4 100644
--- a/pkgs/by-name/ab/abbaye-des-morts/package.nix
+++ b/pkgs/by-name/ab/abbaye-des-morts/package.nix
@@ -39,11 +39,11 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/applications
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://locomalito.com/abbaye_des_morts.php";
     description = "Retro arcade video game";
     mainProgram = "abbayev2";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.marius851000 ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ marius851000 ];
   };
 }
diff --git a/pkgs/by-name/ab/abbreviate/package.nix b/pkgs/by-name/ab/abbreviate/package.nix
index 400e168b1ed5..966033c7b8c6 100644
--- a/pkgs/by-name/ab/abbreviate/package.nix
+++ b/pkgs/by-name/ab/abbreviate/package.nix
@@ -34,12 +34,12 @@ buildGoModule rec {
       --zsh <($out/bin/abbreviate completion zsh)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Shorten your strings using common abbreviations";
     mainProgram = "abbreviate";
     homepage = "https://github.com/dnnrly/abbreviate";
     changelog = "https://github.com/dnnrly/abbreviate/releases/tag/${src.rev}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ figsoda ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ figsoda ];
   };
 }
diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
index 45677ec9d697..54672c1d674f 100644
--- a/pkgs/by-name/ab/abc-verifier/package.nix
+++ b/pkgs/by-name/ab/abc-verifier/package.nix
@@ -29,15 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
   # needed by yosys
   passthru.rev = finalAttrs.src.rev;
 
-  meta = with lib; {
+  meta = {
     description = "Tool for squential logic synthesis and formal verification";
     homepage = "https://people.eecs.berkeley.edu/~alanmi/abc";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       thoughtpolice
       Luflosi
     ];
     mainProgram = "abc";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ab/abcm2ps/package.nix b/pkgs/by-name/ab/abcm2ps/package.nix
index 41633768c0ae..8eb66b52e9e5 100644
--- a/pkgs/by-name/ab/abcm2ps/package.nix
+++ b/pkgs/by-name/ab/abcm2ps/package.nix
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "http://moinejf.free.fr/";
-    license = licenses.lgpl3Plus;
+    license = lib.licenses.lgpl3Plus;
     description = "Command line program which converts ABC to music sheet in PostScript or SVG format";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.dotlambda ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "abcm2ps";
   };
 })
diff --git a/pkgs/by-name/ab/abduco/package.nix b/pkgs/by-name/ab/abduco/package.nix
index df318ca8c340..6526d8d6e806 100644
--- a/pkgs/by-name/ab/abduco/package.nix
+++ b/pkgs/by-name/ab/abduco/package.nix
@@ -53,12 +53,12 @@ stdenv.mkDerivation {
     })
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://brain-dump.org/projects/abduco";
-    license = licenses.isc;
+    license = lib.licenses.isc;
     description = "Allows programs to be run independently from its controlling terminal";
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = lib.platforms.unix;
     mainProgram = "abduco";
   };
 }
diff --git a/pkgs/by-name/ab/abi-compliance-checker/package.nix b/pkgs/by-name/ab/abi-compliance-checker/package.nix
index 0d4f133ab16f..4351670a8c6e 100644
--- a/pkgs/by-name/ab/abi-compliance-checker/package.nix
+++ b/pkgs/by-name/ab/abi-compliance-checker/package.nix
@@ -28,12 +28,12 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "prefix=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://lvc.github.io/abi-compliance-checker";
     description = "Tool for checking backward API/ABI compatibility of a C/C++ library";
     mainProgram = "abi-compliance-checker";
-    license = licenses.lgpl21;
-    maintainers = [ maintainers.bhipple ];
-    platforms = platforms.all;
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ bhipple ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ab/abi-dumper/package.nix b/pkgs/by-name/ab/abi-dumper/package.nix
index a681a48d28c2..863a42df406d 100644
--- a/pkgs/by-name/ab/abi-dumper/package.nix
+++ b/pkgs/by-name/ab/abi-dumper/package.nix
@@ -36,12 +36,12 @@ stdenv.mkDerivation rec {
   preBuild = "mkdir -p $out";
   makeFlags = [ "prefix=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/lvc/abi-dumper";
     description = "Dump ABI of an ELF object containing DWARF debug info";
     mainProgram = "abi-dumper";
-    license = licenses.lgpl21;
-    maintainers = [ maintainers.bhipple ];
-    platforms = platforms.all;
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ bhipple ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ab/abiword/package.nix b/pkgs/by-name/ab/abiword/package.nix
index 37e919caf1bb..aaac2f39a4f1 100644
--- a/pkgs/by-name/ab/abiword/package.nix
+++ b/pkgs/by-name/ab/abiword/package.nix
@@ -74,13 +74,13 @@ stdenv.mkDerivation rec {
     rev-prefix = "release-";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Word processing program, similar to Microsoft Word";
     mainProgram = "abiword";
     homepage = "https://gitlab.gnome.org/World/AbiWord/";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       pSub
       ylwghst
       sna
diff --git a/pkgs/by-name/ab/abootimg/package.nix b/pkgs/by-name/ab/abootimg/package.nix
index a281480a8c26..a1148560e271 100644
--- a/pkgs/by-name/ab/abootimg/package.nix
+++ b/pkgs/by-name/ab/abootimg/package.nix
@@ -55,11 +55,11 @@ stdenv.mkDerivation rec {
     }
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ggrandou/abootimg";
     description = "Manipulate Android Boot Images";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.flokli ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ flokli ];
   };
 }
diff --git a/pkgs/by-name/ab/abracadabra/package.nix b/pkgs/by-name/ab/abracadabra/package.nix
index 08fac458cdb1..e420ee74fd09 100644
--- a/pkgs/by-name/ab/abracadabra/package.nix
+++ b/pkgs/by-name/ab/abracadabra/package.nix
@@ -49,12 +49,12 @@ stdenv.mkDerivation rec {
     "-DSOAPYSDR=ON"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "DAB/DAB+ radio application";
     homepage = "https://github.com/KejPi/AbracaDABra";
-    platforms = platforms.linux;
-    license = licenses.mit;
-    maintainers = [ maintainers.markuskowa ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ markuskowa ];
     mainProgram = "AbracaDABra";
   };
 }
diff --git a/pkgs/by-name/ac/acc/package.nix b/pkgs/by-name/ac/acc/package.nix
index 894aa7ce588e..24519ce9e909 100644
--- a/pkgs/by-name/ac/acc/package.nix
+++ b/pkgs/by-name/ac/acc/package.nix
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "ACS script compiler for use with ZDoom and Hexen";
     homepage = "https://zdoom.org/wiki/ACC";
-    license = licenses.activision;
-    maintainers = with maintainers; [ emilytrau ];
-    platforms = platforms.all;
+    license = lib.licenses.activision;
+    maintainers = with lib.maintainers; [ emilytrau ];
+    platforms = lib.platforms.all;
     mainProgram = "acc";
   };
 })
diff --git a/pkgs/by-name/ac/accelergy/package.nix b/pkgs/by-name/ac/accelergy/package.nix
index 554509913d5c..633355a901f2 100644
--- a/pkgs/by-name/ac/accelergy/package.nix
+++ b/pkgs/by-name/ac/accelergy/package.nix
@@ -22,10 +22,10 @@ python3Packages.buildPythonApplication {
     setuptools
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Architecture-level energy/area estimator for accelerator designs";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://accelergy.mit.edu/";
-    maintainers = with maintainers; [ gdinh ];
+    maintainers = with lib.maintainers; [ gdinh ];
   };
 }
diff --git a/pkgs/by-name/ac/accountsservice/package.nix b/pkgs/by-name/ac/accountsservice/package.nix
index 49ec225068b1..64c24bb66b0b 100644
--- a/pkgs/by-name/ac/accountsservice/package.nix
+++ b/pkgs/by-name/ac/accountsservice/package.nix
@@ -100,12 +100,12 @@ stdenv.mkDerivation rec {
     patchShebangs meson_post_install.py
   '';
 
-  meta = with lib; {
+  meta = {
     description = "D-Bus interface for user account query and manipulation";
     homepage = "https://www.freedesktop.org/wiki/Software/AccountsService";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ pSub ];
-    teams = [ teams.freedesktop ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pSub ];
+    teams = with lib.teams; [ freedesktop ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ac/acct/package.nix b/pkgs/by-name/ac/acct/package.nix
index e92e5b0aeecd..ec7b5c10f6ce 100644
--- a/pkgs/by-name/ac/acct/package.nix
+++ b/pkgs/by-name/ac/acct/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "GNU Accounting Utilities, login and process accounting utilities";
 
     longDescription = ''
@@ -25,11 +25,11 @@ stdenv.mkDerivation rec {
       execution statistics.
     '';
 
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
 
     homepage = "https://www.gnu.org/software/acct/";
 
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ac/accuraterip-checksum/package.nix b/pkgs/by-name/ac/accuraterip-checksum/package.nix
index 848f00c2d283..a72fa2f6ec48 100644
--- a/pkgs/by-name/ac/accuraterip-checksum/package.nix
+++ b/pkgs/by-name/ac/accuraterip-checksum/package.nix
@@ -26,12 +26,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Program for computing the AccurateRip checksum of singletrack WAV files";
     homepage = "https://github.com/leo-bogert/accuraterip-checksum";
-    license = licenses.gpl3;
-    maintainers = [ ];
-    platforms = with platforms; linux;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
     mainProgram = "accuraterip-checksum";
   };
 }
diff --git a/pkgs/by-name/ac/ace/package.nix b/pkgs/by-name/ac/ace/package.nix
index f3c0ab54164e..6b927e741c95 100644
--- a/pkgs/by-name/ac/ace/package.nix
+++ b/pkgs/by-name/ac/ace/package.nix
@@ -41,12 +41,12 @@ stdenv.mkDerivation rec {
     > include/makeinclude/platform_macros.GNU
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.dre.vanderbilt.edu/~schmidt/ACE.html";
     description = "ADAPTIVE Communication Environment";
     mainProgram = "ace_gperf";
-    license = licenses.doc;
-    maintainers = with maintainers; [ nico202 ];
-    platforms = platforms.linux;
+    license = lib.licenses.doc;
+    maintainers = with lib.maintainers; [ nico202 ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ac/acgtk/package.nix b/pkgs/by-name/ac/acgtk/package.nix
index 599e2f522002..38c494ae8301 100644
--- a/pkgs/by-name/ac/acgtk/package.nix
+++ b/pkgs/by-name/ac/acgtk/package.nix
@@ -66,11 +66,11 @@ stdenv.mkDerivation {
     dune install --prefix $out --libdir $OCAMLFIND_DESTDIR
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://acg.loria.fr/";
     description = "Toolkit for developing ACG signatures and lexicon";
-    license = licenses.cecill20;
+    license = lib.licenses.cecill20;
     inherit (ocamlPackages.ocaml.meta) platforms;
-    maintainers = [ maintainers.jirkamarsik ];
+    maintainers = with lib.maintainers; [ jirkamarsik ];
   };
 }
diff --git a/pkgs/by-name/ac/acltoolkit/package.nix b/pkgs/by-name/ac/acltoolkit/package.nix
index fcaa288e186a..29830ac625ae 100644
--- a/pkgs/by-name/ac/acltoolkit/package.nix
+++ b/pkgs/by-name/ac/acltoolkit/package.nix
@@ -37,11 +37,11 @@ python3.pkgs.buildPythonPackage {
     "acltoolkit"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "ACL abuse swiss-knife";
     mainProgram = "acltoolkit";
     homepage = "https://github.com/zblurx/acltoolkit";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
diff --git a/pkgs/by-name/ac/acme/package.nix b/pkgs/by-name/ac/acme/package.nix
index d1795552dc8d..0712590464f8 100644
--- a/pkgs/by-name/ac/acme/package.nix
+++ b/pkgs/by-name/ac/acme/package.nix
@@ -25,12 +25,12 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "BINDIR=$(out)/bin" ];
 
-  meta = with lib; {
+  meta = {
     description = "Multi-platform cross assembler for 6502/6510/65816 CPUs";
     mainProgram = "acme";
     homepage = "https://sourceforge.net/projects/acme-crossass/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ OPNA2608 ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
   };
 }
diff --git a/pkgs/by-name/ac/actkbd/package.nix b/pkgs/by-name/ac/actkbd/package.nix
index 154d50c4d43a..bd838c13f50a 100644
--- a/pkgs/by-name/ac/actkbd/package.nix
+++ b/pkgs/by-name/ac/actkbd/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     cp -r README samples $out/share/doc/actkbd
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Keyboard shortcut daemon";
     longDescription = ''
       actkbd is a simple daemon that binds actions to keyboard events
@@ -32,9 +32,9 @@ stdenv.mkDerivation rec {
       recognises key combinations and can handle press, repeat and
       release events.
     '';
-    license = licenses.gpl2Only;
+    license = lib.licenses.gpl2Only;
     homepage = "http://users.softlab.ece.ntua.gr/~thkala/projects/actkbd/";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "actkbd";
   };
 }
diff --git a/pkgs/by-name/ad/ad-ldap-enum/package.nix b/pkgs/by-name/ad/ad-ldap-enum/package.nix
index 3b8f074eba3c..066b79b6b8a1 100644
--- a/pkgs/by-name/ad/ad-ldap-enum/package.nix
+++ b/pkgs/by-name/ad/ad-ldap-enum/package.nix
@@ -41,11 +41,11 @@ stdenvNoCC.mkDerivation {
     runHook postFixup
   '';
 
-  meta = with lib; {
+  meta = {
     description = "LDAP based Active Directory user and group enumeration tool";
     homepage = "https://github.com/CroweCybersecurity/ad-ldap-enum";
-    license = licenses.mit;
-    maintainers = with maintainers; [ h7x4 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ h7x4 ];
     platforms = python3.meta.platforms;
     mainProgram = "ad-ldap-enum";
   };
diff --git a/pkgs/by-name/ad/ad-miner/package.nix b/pkgs/by-name/ad/ad-miner/package.nix
index 1fec69883864..81a83ec5f26c 100644
--- a/pkgs/by-name/ad/ad-miner/package.nix
+++ b/pkgs/by-name/ad/ad-miner/package.nix
@@ -33,12 +33,12 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "ad_miner" ];
 
-  meta = with lib; {
+  meta = {
     description = "Active Directory audit tool that leverages cypher queries to crunch data from Bloodhound";
     homepage = "https://github.com/Mazars-Tech/AD_Miner";
     changelog = "https://github.com/Mazars-Tech/AD_Miner/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "AD-miner";
   };
 }
diff --git a/pkgs/by-name/ad/adafruit-ampy/package.nix b/pkgs/by-name/ad/adafruit-ampy/package.nix
index 0cf5ba087a49..71b10e83f1d0 100644
--- a/pkgs/by-name/ad/adafruit-ampy/package.nix
+++ b/pkgs/by-name/ad/adafruit-ampy/package.nix
@@ -25,11 +25,11 @@ buildPythonApplication rec {
   # No tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pycampers/ampy";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     description = "Utility to interact with a MicroPython board over a serial connection";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "ampy";
   };
 }
diff --git a/pkgs/by-name/ad/adapta-backgrounds/package.nix b/pkgs/by-name/ad/adapta-backgrounds/package.nix
index 109fe4c512ca..bf4cc0ab8f10 100644
--- a/pkgs/by-name/ad/adapta-backgrounds/package.nix
+++ b/pkgs/by-name/ad/adapta-backgrounds/package.nix
@@ -27,14 +27,14 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [ glib ];
 
-  meta = with lib; {
+  meta = {
     description = "Wallpaper collection for adapta-project";
     homepage = "https://github.com/adapta-project/adapta-backgrounds";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2
       cc-by-sa-40
     ];
-    platforms = platforms.all;
-    maintainers = with maintainers; [ romildo ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ romildo ];
   };
 }
diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index 67d3ffe76968..02542511e9e8 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -54,14 +54,14 @@ stdenv.mkDerivation rec {
     "--disable-unity"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Adaptive GTK theme based on Material Design Guidelines";
     homepage = "https://github.com/adapta-project/adapta-gtk-theme";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl2
       cc-by-sa-30
     ];
-    platforms = platforms.linux;
-    maintainers = [ maintainers.romildo ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
   };
 }
diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index 5a2022283951..9f3bbc04b7b8 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -162,11 +162,11 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/AdaptiveCpp/AdaptiveCpp";
     description = "Multi-backend implementation of SYCL for CPUs and GPUs";
     mainProgram = "acpp";
-    maintainers = with maintainers; [ yboettcher ];
-    license = licenses.bsd2;
+    maintainers = with lib.maintainers; [ yboettcher ];
+    license = lib.licenses.bsd2;
   };
 })
diff --git a/pkgs/by-name/ad/adcskiller/package.nix b/pkgs/by-name/ad/adcskiller/package.nix
index d605d2cfb820..ffd59b2067bf 100644
--- a/pkgs/by-name/ad/adcskiller/package.nix
+++ b/pkgs/by-name/ad/adcskiller/package.nix
@@ -36,11 +36,11 @@ python3.pkgs.buildPythonApplication {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Python-based tool designed to automate the process of discovering and exploiting Active Directory Certificate Services (ADCS) vulnerabilities";
     homepage = "https://github.com/grimlockx/ADCSKiller";
-    license = licenses.mit;
-    maintainers = with maintainers; [ exploitoverload ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ exploitoverload ];
     mainProgram = "ADCSKiller";
   };
 }
diff --git a/pkgs/by-name/ad/addic7ed-cli/package.nix b/pkgs/by-name/ad/addic7ed-cli/package.nix
index 8cf1b4eaf011..c5dd68fd3d05 100644
--- a/pkgs/by-name/ad/addic7ed-cli/package.nix
+++ b/pkgs/by-name/ad/addic7ed-cli/package.nix
@@ -22,12 +22,12 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
   pythonImportsCheck = [ "addic7ed_cli" ];
 
-  meta = with lib; {
+  meta = {
     description = "Commandline access to addic7ed subtitles";
     homepage = "https://github.com/BenoitZugmeyer/addic7ed-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aethelz ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aethelz ];
+    platforms = lib.platforms.unix;
     mainProgram = "addic7ed";
   };
 }
diff --git a/pkgs/by-name/ad/addlicense/package.nix b/pkgs/by-name/ad/addlicense/package.nix
index 528282c13828..55d92b1cf306 100644
--- a/pkgs/by-name/ad/addlicense/package.nix
+++ b/pkgs/by-name/ad/addlicense/package.nix
@@ -29,11 +29,11 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  meta = with lib; {
+  meta = {
     description = "Ensures source code files have copyright license headers by scanning directory patterns recursively";
     homepage = "https://github.com/google/addlicense";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
     mainProgram = "addlicense";
   };
 }
