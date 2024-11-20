From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `mindustry` (and `mindustry-wayland`) on aarch64-linux
Date: Wed, 20 Nov 2024 08:27:33 +0000
Message-ID: <357501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357501
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build `mindustry` and/or `mindustry-wayland` on aarch64-linux
2. See error from Gradle

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/0mi8p8pc8s01y35pwyp88r7g5paxc066-0001-fix-include-path-for-SDL2-on-linux.patch
patching file Arc/backends/backend-sdl/src/arc/backend/sdl/jni/SDL.java
Hunk #1 succeeded at 8 with fuzz 1.
applying patch /nix/store/3830i2h554yyg4953wvw55w3nrj03qy8-2a91c51bf45d700091e397fd0b62384763901ae6.patch
patching file Arc/backends/backend-sdl/build.gradle
patching file Arc/gradle/wrapper/gradle-wrapper.properties
applying patch /nix/store/cam8vlqhdjnqqnfa7zkvi99slykg4yjh-d7f8ea858c425410dbd43374271a703d4443b432.patch
patching file Arc/backends/backend-sdl/build.gradle
patching file Arc/extensions/freetype/build.gradle
applying patch /nix/store/jms94vl91vdb1mxymq19yyxis1qdkasg-always-use-local-arc-1.patch
patching file Mindustry/build.gradle
patching file Mindustry/settings.gradle
applying patch /nix/store/38mrc9vgbif13ksxdqkknh7gxlh8mh52-always-use-local-arc-2.patch
patching file Mindustry/build.gradle
applying patch /nix/store/9sfab6bwdhr37v90y9rp2fmjnsxlr7pi-always-use-local-arc-3.patch
patching file Mindustry/build.gradle
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/tmp.99aCM4Ampm /build/Mindustry
/build/Mindustry
Owner: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Issuer: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Serial number: 3e4c5e5b9f5d1cd795272315b58130554fe3fb73
Valid from: Wed Nov 20 08:21:49 UTC 2024 until: Thu Nov 21 08:21:49 UTC 2024
Certificate fingerprints:
	 SHA1: D8:27:A6:A8:37:53:52:E4:78:BA:27:DB:E6:2A:FE:D2:36:68:1F:65
	 SHA256: 85:59:DC:79:17:FF:41:50:21:FA:DE:93:7B:D8:1D:F8:B3:D4:5A:2E:53:BD:AC:42:6A:95:F9:DC:D2:21:05:66
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 3

Extensions: 

#1: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: DB 42 C8 E6 9D A0 C8 5C   DB B2 AD EA 47 EE F0 E1  .B.....\....G...
0010: E1 1F DD 28                                        ...(
]
]

#2: ObjectId: 2.5.29.19 Criticality=true
BasicConstraints:[
  CA:true
  PathLen: no limit
]

#3: ObjectId: 2.5.29.14 Criticality=false
SubjectKeyIdentifier [
KeyIdentifier [
0000: DB 42 C8 E6 9D A0 C8 5C   DB B2 AD EA 47 EE F0 E1  .B.....\....G...
0010: E1 1F DD 28                                        ...(
]
]

Trust this certificate? [no]:  Certificate was added to keystore
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

Welcome to Gradle 8.10.2!

Here are the highlights of this release:
 - Support for Java 23
 - Faster configuration cache
 - Better configuration cache reports

For more details see https://docs.gradle.org/8.10.2/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
No Android SDK found. Skipping Android module.
Compiling with localArc

> Configure project :Arc:backends:backend-sdl
Fetching GLEW source...

> Task :Arc:arc-core:compileJava
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :Arc:extensions:packer:compileJava
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :Arc:extensions:packer:processResources NO-SOURCE
> Task :Arc:extensions:packer:classes
> Task :Arc:extensions:packer:jar
> Task :Arc:arc-core:processResources NO-SOURCE
> Task :Arc:arc-core:classes
> Task :Arc:arc-core:jar

> Configure project :
Compiling with build: '146'

> Configure project :desktop
Scheduling sprite packing.

> Task :annotations:clearCache
> Task :Arc:extensions:arcnet:compileJava
> Task :Arc:extensions:fx:compileJava
> Task :Arc:extensions:g3d:compileJava
> Task :Arc:extensions:freetype:compileJava
> Task :Arc:extensions:flabel:compileJava
> Task :Arc:backends:backend-headless:compileJava
> Task :Arc:extensions:arcnet:processResources NO-SOURCE
> Task :Arc:extensions:arcnet:classes
> Task :Arc:extensions:arcnet:jar
> Task :Arc:extensions:fx:processResources
> Task :Arc:extensions:fx:classes
> Task :Arc:extensions:fx:jar
> Task :Arc:extensions:g3d:processResources NO-SOURCE
> Task :Arc:extensions:g3d:classes
> Task :Arc:extensions:g3d:jar
> Task :Arc:extensions:freetype:processResources NO-SOURCE
> Task :Arc:extensions:freetype:classes
> Task :Arc:extensions:freetype:jar
> Task :Arc:extensions:flabel:processResources NO-SOURCE
> Task :Arc:extensions:flabel:classes
> Task :Arc:extensions:flabel:jar
> Task :Arc:backends:backend-headless:processResources NO-SOURCE
> Task :Arc:backends:backend-headless:classes
> Task :Arc:backends:backend-headless:jar
> Task :annotations:compileJava
> Task :core:clearCache
> Task :annotations:processResources
> Task :annotations:classes
> Task :annotations:jar
> Task :core:kaptGenerateStubsKotlin SKIPPED
> Task :core:preGen UP-TO-DATE
> Task :core:processResources NO-SOURCE
> Task :server:clearCache
> Task :server:processResources NO-SOURCE

> Task :core:kaptKotlin
warning: Supported source version 'RELEASE_8' from annotation processor 'org.jetbrains.kotlin.kapt3.base.ProcessorWrapper' less than -source '17'
warning: Supported source version 'RELEASE_8' from annotation processor 'org.jetbrains.kotlin.kapt3.base.ProcessorWrapper' less than -source '17'
warning: Supported source version 'RELEASE_8' from annotation processor 'org.jetbrains.kotlin.kapt3.base.ProcessorWrapper' less than -source '17'
warning: Supported source version 'RELEASE_8' from annotation processor 'org.jetbrains.kotlin.kapt3.base.ProcessorWrapper' less than -source '17'
warning: Supported source version 'RELEASE_8' from annotation processor 'org.jetbrains.kotlin.kapt3.base.ProcessorWrapper' less than -source '17'
warning: Supported source version 'RELEASE_8' from annotation processor 'org.jetbrains.kotlin.kapt3.base.ProcessorWrapper' less than -source '17'

> Task :core:compileKotlin SKIPPED
> Task :core:compileJava
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :core:classes
> Task :core:inspectClassesForKotlinIC SKIPPED
> Task :core:jar
> Task :server:compileJava
> Task :server:classes
> Task :server:dist

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 1m 35s
28 actionable tasks: 28 executed
/build/Arc /build/Mindustry
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 

> Configure project :backends:backend-sdl
Fetching SDL-mingw builds...

> Task :arc-core:compileJava UP-TO-DATE
> Task :arc-core:processResources NO-SOURCE
> Task :arc-core:classes UP-TO-DATE

> Task :arc-core:preJni
Fetching stb_image source...

> Task :arc-core:jnigen
Skipping '/build/Arc/arc-core/src/arc/Input.java', no JNI code found.
Generating C/C++ for '/build/Arc/arc-core/src/arc/audio/Soloud.java'...done
Skipping '/build/Arc/arc-core/src/arc/files/Fi.java', no JNI code found.
Generating C/C++ for '/build/Arc/arc-core/src/arc/graphics/Pixmap.java'...done
Skipping '/build/Arc/arc-core/src/arc/graphics/gl/GLFrameBuffer.java', no JNI code found.
Skipping '/build/Arc/arc-core/src/arc/graphics/gl/Shader.java', no JNI code found.
Skipping '/build/Arc/arc-core/src/arc/scene/actions/RunnableAction.java', no JNI code found.
Skipping '/build/Arc/arc-core/src/arc/util/ArcNativesLoader.java', no JNI code found.
Generating C/C++ for '/build/Arc/arc-core/src/arc/util/Buffers.java'...done
Skipping '/build/Arc/arc-core/src/arc/util/SharedLibraryLoader.java', no JNI code found.
Skipping '/build/Arc/arc-core/src/arc/util/io/Streams.java', no JNI code found.
Wrote target 'Linux64' build script '/build/Arc/arc-core/jni/build-linux64.xml'
Wrote target 'Windows' build script '/build/Arc/arc-core/jni/build-windows32.xml'
Wrote target 'Windows64' build script '/build/Arc/arc-core/jni/build-windows64.xml'
Wrote target 'Android' build script '/build/Arc/arc-core/jni/build-android32.xml'
Wrote target 'MacOsX64' build script '/build/Arc/arc-core/jni/build-macosx64.xml'
Wrote target 'MacOsX64' build script '/build/Arc/arc-core/jni/build-macosx64.xml'
Wrote target 'IOS' build script '/build/Arc/arc-core/jni/build-ios32.xml'
Wrote master build script '/build/Arc/arc-core/jni/build.xml'

> Task :arc-core:fixWrap
--FIXING SCRIPTS--
Apache Ant(TM) version 1.10.15 compiled on August 25 2024
Buildfile: /build/Arc/arc-core/jni/build-android32.xml
Detected Java version: 21 in: /nix/store/yndrlpsh5sfx13kkm07kl9r7c6w72lsb-openjdk-21.0.5+11/lib/openjdk
Detected OS: Linux
parsing buildfile /build/Arc/arc-core/jni/build-android32.xml with URI = file:/build/Arc/arc-core/jni/build-android32.xml
Project base dir set to: /build/Arc/arc-core/jni
parsing buildfile jar:file:/nix/store/9q4yf8zinh1925jvsm8ix4mxk60pm45h-ant-1.10.15/lib/ant/lib/ant.jar!/org/apache/tools/ant/antlib.xml with URI = jar:file:/nix/store/9q4yf8zinh1925jvsm8ix4mxk60pm45h-ant-1.10.15/lib/ant/lib/ant.jar!/org/apache/tools/ant/antlib.xml from a zip file
 [property] Loading Environment env.
Build sequence for target(s) `clean' is [check-for-ndk, clean]
Complete build sequence is [check-for-ndk, clean, precompile, compile-natives, postcompile, ]

check-for-ndk:
Property "env.NDK_HOME" has not been set
[available] Searching /build/Arc/arc-core/jni/${env.NDK_HOME}
[available] Unable to find ndk-build
Property "ndk-build-found" has not been set

clean:
Skipped because property 'has-ndk-build' not set.
Build sequence for target(s) `postcompile' is [check-for-ndk, precompile, compile-natives, postcompile]
Complete build sequence is [check-for-ndk, precompile, compile-natives, postcompile, clean, ]

check-for-ndk:
Property "env.NDK_HOME" has not been set
[available] Searching /build/Arc/arc-core/jni/${env.NDK_HOME}
[available] Unable to find ndk-build
Property "ndk-build-found" has not been set

precompile:

compile-natives:
Skipped because property 'has-ndk-build' not set.

postcompile:

BUILD SUCCESSFUL
Total time: 0 seconds

> Task :arc-core:jnigenBuildAndroid
Executing '[ant, -f, /build/Arc/arc-core/jni/build-android32.xml, -Drelease=true, clean, postcompile, -v]'
Apache Ant(TM) version 1.10.15 compiled on August 25 2024
Buildfile: /build/Arc/arc-core/jni/build-linux64.xml
Detected Java version: 21 in: /nix/store/yndrlpsh5sfx13kkm07kl9r7c6w72lsb-openjdk-21.0.5+11/lib/openjdk
Detected OS: Linux
parsing buildfile /build/Arc/arc-core/jni/build-linux64.xml with URI = file:/build/Arc/arc-core/jni/build-linux64.xml
Project base dir set to: /build/Arc/arc-core/jni
parsing buildfile jar:file:/nix/store/9q4yf8zinh1925jvsm8ix4mxk60pm45h-ant-1.10.15/lib/ant/lib/ant.jar!/org/apache/tools/ant/antlib.xml with URI = jar:file:/nix/store/9q4yf8zinh1925jvsm8ix4mxk60pm45h-ant-1.10.15/lib/ant/lib/ant.jar!/org/apache/tools/ant/antlib.xml from a zip file
 [property] Loading Environment env.
Build sequence for target(s) `clean' is [clean]
Complete build sequence is [clean, precompile, create-build-dir, compile, link, strip, postcompile, ]

clean:
   [delete] Directory does not exist: /build/Arc/arc-core/build/target/native/linux64
Build sequence for target(s) `postcompile' is [precompile, create-build-dir, compile, link, strip, postcompile]
Complete build sequence is [precompile, create-build-dir, compile, link, strip, postcompile, clean, ]

precompile:
Property "env.Path" has not been set
Property "env.Path" has not been set
[available] Searching /nix/store/r0yy5v0hb9q0y3k4r98jjy3z5q332xv8-pkg-config-wrapper-0.29.2/bin
[available] Searching /nix/store/gnqbysib83yysnzmgmjdpasvxghl48fw-gradle-8.10.2/bin
[available] Searching /nix/store/1ml945jixdpxjxcrfqbkf4hj80kanaln-openjdk-17.0.13+11/bin
[available] Searching /nix/store/9q4yf8zinh1925jvsm8ix4mxk60pm45h-ant-1.10.15/bin
[available] Searching /nix/store/6ydf7d2j8lcszzvmadnyxsf11ikx517h-curl-8.11.0-dev/bin
[available] Searching /nix/store/zmygg1x8590lll6id2w7q60dm7kjinzw-brotli-1.1.0/bin
[available] Searching /nix/store/r99nzkxjq5f532kfc7msvill22hxrjgg-krb5-1.21.3-dev/bin
[available] Searching /nix/store/v6hq6v1w29gw3i9p7xw6l4hjqjldqrr3-krb5-1.21.3-lib/bin
[available] Searching /nix/store/s0x9ddvy3wfpapvwy6hvysv45i4b6jia-krb5-1.21.3/bin
[available] Searching /nix/store/npwa9qwzpraw568p8zjgyk5397vwmp64-nghttp2-1.64.0/bin
[available] Searching /nix/store/jz3dpfv7daaz3djxbx36jrvq4v8irydr-libidn2-2.3.7-bin/bin
[available] Searching /nix/store/wwki5wqnbyj0llz2v6mz1r0fc9z4m4bd-openssl-3.3.2-bin/bin
[available] Searching /nix/store/na6qyhlz48jsi9pykvk6m2v07hmacl07-libpsl-0.21.5-bin/bin
[available] Searching /nix/store/9akpc6ybwkayrhv43m55rzqadcm3by10-zstd-1.5.6-bin/bin
[available] Searching /nix/store/7nsgwbwnai7dhag1i9qwc1spgw76hgm5-zstd-1.5.6/bin
[available] Searching /nix/store/3h40h6q80knif55wvdx0qcz72fjw8crc-curl-8.11.0-bin/bin
[available] Searching /nix/store/vdsvwl978hl366d2wazljyq5pm4fg8av-wget-1.25.0/bin
[available] Searching /nix/store/dm9f7nyl7lnlais7szqancr8236hmqfz-patchelf-0.15.0/bin
[available] Searching /nix/store/2r2xi5pbg29bsmqywsm5zgl8l7adky4i-gcc-wrapper-13.3.0/bin
[available] Found: g++ in /nix/store/2r2xi5pbg29bsmqywsm5zgl8l7adky4i-gcc-wrapper-13.3.0/bin
[available] Searching /nix/store/r0yy5v0hb9q0y3k4r98jjy3z5q332xv8-pkg-config-wrapper-0.29.2/bin
[available] Searching /nix/store/gnqbysib83yysnzmgmjdpasvxghl48fw-gradle-8.10.2/bin
[available] Searching /nix/store/1ml945jixdpxjxcrfqbkf4hj80kanaln-openjdk-17.0.13+11/bin
[available] Searching /nix/store/9q4yf8zinh1925jvsm8ix4mxk60pm45h-ant-1.10.15/bin
[available] Searching /nix/store/6ydf7d2j8lcszzvmadnyxsf11ikx517h-curl-8.11.0-dev/bin
[available] Searching /nix/store/zmygg1x8590lll6id2w7q60dm7kjinzw-brotli-1.1.0/bin
[available] Searching /nix/store/r99nzkxjq5f532kfc7msvill22hxrjgg-krb5-1.21.3-dev/bin
[available] Searching /nix/store/v6hq6v1w29gw3i9p7xw6l4hjqjldqrr3-krb5-1.21.3-lib/bin
[available] Searching /nix/store/s0x9ddvy3wfpapvwy6hvysv45i4b6jia-krb5-1.21.3/bin
[available] Searching /nix/store/npwa9qwzpraw568p8zjgyk5397vwmp64-nghttp2-1.64.0/bin
[available] Searching /nix/store/jz3dpfv7daaz3djxbx36jrvq4v8irydr-libidn2-2.3.7-bin/bin
[available] Searching /nix/store/wwki5wqnbyj0llz2v6mz1r0fc9z4m4bd-openssl-3.3.2-bin/bin
[available] Searching /nix/store/na6qyhlz48jsi9pykvk6m2v07hmacl07-libpsl-0.21.5-bin/bin
[available] Searching /nix/store/9akpc6ybwkayrhv43m55rzqadcm3by10-zstd-1.5.6-bin/bin
[available] Searching /nix/store/7nsgwbwnai7dhag1i9qwc1spgw76hgm5-zstd-1.5.6/bin
[available] Searching /nix/store/3h40h6q80knif55wvdx0qcz72fjw8crc-curl-8.11.0-bin/bin
[available] Searching /nix/store/vdsvwl978hl366d2wazljyq5pm4fg8av-wget-1.25.0/bin
[available] Searching /nix/store/dm9f7nyl7lnlais7szqancr8236hmqfz-patchelf-0.15.0/bin
[available] Searching /nix/store/2r2xi5pbg29bsmqywsm5zgl8l7adky4i-gcc-wrapper-13.3.0/bin
[available] Found: gcc in /nix/store/2r2xi5pbg29bsmqywsm5zgl8l7adky4i-gcc-wrapper-13.3.0/bin
Property "env.Path" has not been set
[available] Searching /nix/store/r0yy5v0hb9q0y3k4r98jjy3z5q332xv8-pkg-config-wrapper-0.29.2/bin
[available] Searching /nix/store/gnqbysib83yysnzmgmjdpasvxghl48fw-gradle-8.10.2/bin
[available] Searching /nix/store/1ml945jixdpxjxcrfqbkf4hj80kanaln-openjdk-17.0.13+11/bin
[available] Searching /nix/store/9q4yf8zinh1925jvsm8ix4mxk60pm45h-ant-1.10.15/bin
[available] Searching /nix/store/6ydf7d2j8lcszzvmadnyxsf11ikx517h-curl-8.11.0-dev/bin
[available] Searching /nix/store/zmygg1x8590lll6id2w7q60dm7kjinzw-brotli-1.1.0/bin
[available] Searching /nix/store/r99nzkxjq5f532kfc7msvill22hxrjgg-krb5-1.21.3-dev/bin
[available] Searching /nix/store/v6hq6v1w29gw3i9p7xw6l4hjqjldqrr3-krb5-1.21.3-lib/bin
[available] Searching /nix/store/s0x9ddvy3wfpapvwy6hvysv45i4b6jia-krb5-1.21.3/bin
[available] Searching /nix/store/npwa9qwzpraw568p8zjgyk5397vwmp64-nghttp2-1.64.0/bin
[available] Searching /nix/store/jz3dpfv7daaz3djxbx36jrvq4v8irydr-libidn2-2.3.7-bin/bin
[available] Searching /nix/store/wwki5wqnbyj0llz2v6mz1r0fc9z4m4bd-openssl-3.3.2-bin/bin
[available] Searching /nix/store/na6qyhlz48jsi9pykvk6m2v07hmacl07-libpsl-0.21.5-bin/bin
[available] Searching /nix/store/9akpc6ybwkayrhv43m55rzqadcm3by10-zstd-1.5.6-bin/bin
[available] Searching /nix/store/7nsgwbwnai7dhag1i9qwc1spgw76hgm5-zstd-1.5.6/bin
[available] Searching /nix/store/3h40h6q80knif55wvdx0qcz72fjw8crc-curl-8.11.0-bin/bin
[available] Searching /nix/store/vdsvwl978hl366d2wazljyq5pm4fg8av-wget-1.25.0/bin
[available] Searching /nix/store/dm9f7nyl7lnlais7szqancr8236hmqfz-patchelf-0.15.0/bin
[available] Searching /nix/store/2r2xi5pbg29bsmqywsm5zgl8l7adky4i-gcc-wrapper-13.3.0/bin
[available] Found: strip in /nix/store/2r2xi5pbg29bsmqywsm5zgl8l7adky4i-gcc-wrapper-13.3.0/bin

create-build-dir:
     [copy] arc_audio_Soloud.cpp added as arc_audio_Soloud.cpp doesn't exist.
     [copy] arc_graphics_Pixmap.cpp added as arc_graphics_Pixmap.cpp doesn't exist.
     [copy] arc_util_Buffers.cpp added as arc_util_Buffers.cpp doesn't exist.
     [copy] soloud/src/audiosource/wav/dr_flac.h added as soloud/src/audiosource/wav/dr_flac.h doesn't exist.
     [copy] soloud/src/audiosource/wav/dr_impl.cpp added as soloud/src/audiosource/wav/dr_impl.cpp doesn't exist.
     [copy] soloud/src/audiosource/wav/dr_mp3.h added as soloud/src/audiosource/wav/dr_mp3.h doesn't exist.
     [copy] soloud/src/audiosource/wav/dr_wav.h added as soloud/src/audiosource/wav/dr_wav.h doesn't exist.
     [copy] soloud/src/audiosource/wav/soloud_wav.cpp added as soloud/src/audiosource/wav/soloud_wav.cpp doesn't exist.
     [copy] soloud/src/audiosource/wav/soloud_wav_ogg.cpp added as soloud/src/audiosource/wav/soloud_wav_ogg.cpp doesn't exist.
     [copy] soloud/src/audiosource/wav/soloud_wavstream.cpp added as soloud/src/audiosource/wav/soloud_wavstream.cpp doesn't exist.
     [copy] soloud/src/audiosource/wav/soloud_wavstream_ogg.cpp added as soloud/src/audiosource/wav/soloud_wavstream_ogg.cpp doesn't exist.
     [copy] soloud/src/audiosource/wav/stb_vorbis.c added as soloud/src/audiosource/wav/stb_vorbis.c doesn't exist.
     [copy] soloud/src/audiosource/wav/stb_vorbis.h added as soloud/src/audiosource/wav/stb_vorbis.h doesn't exist.
     [copy] soloud/src/backend/miniaudio/soloud_miniaudio.cpp added as soloud/src/backend/miniaudio/soloud_miniaudio.cpp doesn't exist.
     [copy] soloud/src/core/soloud.cpp added as soloud/src/core/soloud.cpp doesn't exist.
     [copy] soloud/src/core/soloud_audiosource.cpp added as soloud/src/core/soloud_audiosource.cpp doesn't exist.
     [copy] soloud/src/core/soloud_bus.cpp added as soloud/src/core/soloud_bus.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_3d.cpp added as soloud/src/core/soloud_core_3d.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_basicops.cpp added as soloud/src/core/soloud_core_basicops.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_faderops.cpp added as soloud/src/core/soloud_core_faderops.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_filterops.cpp added as soloud/src/core/soloud_core_filterops.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_getters.cpp added as soloud/src/core/soloud_core_getters.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_setters.cpp added as soloud/src/core/soloud_core_setters.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_voicegroup.cpp added as soloud/src/core/soloud_core_voicegroup.cpp doesn't exist.
     [copy] soloud/src/core/soloud_core_voiceops.cpp added as soloud/src/core/soloud_core_voiceops.cpp doesn't exist.
     [copy] soloud/src/core/soloud_fader.cpp added as soloud/src/core/soloud_fader.cpp doesn't exist.
     [copy] soloud/src/core/soloud_fft.cpp added as soloud/src/core/soloud_fft.cpp doesn't exist.
     [copy] soloud/src/core/soloud_fft_lut.cpp added as soloud/src/core/soloud_fft_lut.cpp doesn't exist.
     [copy] soloud/src/core/soloud_file.cpp added as soloud/src/core/soloud_file.cpp doesn't exist.
     [copy] soloud/src/core/soloud_filter.cpp added as soloud/src/core/soloud_filter.cpp doesn't exist.
     [copy] soloud/src/core/soloud_misc.cpp added as soloud/src/core/soloud_misc.cpp doesn't exist.
     [copy] soloud/src/core/soloud_queue.cpp added as soloud/src/core/soloud_queue.cpp doesn't exist.
     [copy] soloud/src/core/soloud_thread.cpp added as soloud/src/core/soloud_thread.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_bassboostfilter.cpp added as soloud/src/filter/soloud_bassboostfilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_biquadresonantfilter.cpp added as soloud/src/filter/soloud_biquadresonantfilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_dcremovalfilter.cpp added as soloud/src/filter/soloud_dcremovalfilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_echofilter.cpp added as soloud/src/filter/soloud_echofilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_eqfilter.cpp added as soloud/src/filter/soloud_eqfilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_fftfilter.cpp added as soloud/src/filter/soloud_fftfilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_flangerfilter.cpp added as soloud/src/filter/soloud_flangerfilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_freeverbfilter.cpp added as soloud/src/filter/soloud_freeverbfilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_lofifilter.cpp added as soloud/src/filter/soloud_lofifilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_robotizefilter.cpp added as soloud/src/filter/soloud_robotizefilter.cpp doesn't exist.
     [copy] soloud/src/filter/soloud_waveshaperfilter.cpp added as soloud/src/filter/soloud_waveshaperfilter.cpp doesn't exist.
     [copy] memcpy_wrap.c added as memcpy_wrap.c doesn't exist.
     [copy] soloud/src/audiosource/wav added as soloud/src/audiosource/wav doesn't exist.
     [copy] soloud/src/core added as soloud/src/core doesn't exist.
     [copy] soloud/src/filter added as soloud/src/filter doesn't exist.
     [copy] Copying 45 files to /build/Arc/arc-core/build/target/native/linux64
     [copy] Copying /build/Arc/arc-core/jni/arc_audio_Soloud.cpp to /build/Arc/arc-core/build/target/native/linux64/arc_audio_Soloud.cpp
     [copy] Copying /build/Arc/arc-core/jni/arc_graphics_Pixmap.cpp to /build/Arc/arc-core/build/target/native/linux64/arc_graphics_Pixmap.cpp
     [copy] Copying /build/Arc/arc-core/jni/arc_util_Buffers.cpp to /build/Arc/arc-core/build/target/native/linux64/arc_util_Buffers.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/dr_flac.h to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/dr_flac.h
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/dr_impl.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/dr_impl.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/dr_mp3.h to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/dr_mp3.h
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/dr_wav.h to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/dr_wav.h
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/soloud_wav.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/soloud_wav.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/soloud_wav_ogg.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/soloud_wav_ogg.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/soloud_wavstream.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/soloud_wavstream.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/soloud_wavstream_ogg.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/soloud_wavstream_ogg.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/stb_vorbis.c to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/stb_vorbis.c
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/audiosource/wav/stb_vorbis.h to /build/Arc/arc-core/build/target/native/linux64/soloud/src/audiosource/wav/stb_vorbis.h
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/backend/miniaudio/soloud_miniaudio.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/backend/miniaudio/soloud_miniaudio.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_audiosource.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_audiosource.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_bus.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_bus.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_3d.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_3d.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_basicops.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_basicops.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_faderops.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_faderops.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_filterops.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_filterops.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_getters.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_getters.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_setters.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_setters.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_voicegroup.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_voicegroup.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_core_voiceops.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_core_voiceops.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_fader.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_fader.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_fft.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_fft.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_fft_lut.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_fft_lut.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_file.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_file.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_filter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_filter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_misc.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_misc.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_queue.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_queue.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/core/soloud_thread.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/core/soloud_thread.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_bassboostfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_bassboostfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_biquadresonantfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_biquadresonantfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_dcremovalfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_dcremovalfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_echofilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_echofilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_eqfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_eqfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_fftfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_fftfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_flangerfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_flangerfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_freeverbfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_freeverbfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_lofifilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_lofifilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_robotizefilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_robotizefilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/soloud/src/filter/soloud_waveshaperfilter.cpp to /build/Arc/arc-core/build/target/native/linux64/soloud/src/filter/soloud_waveshaperfilter.cpp
     [copy] Copying /build/Arc/arc-core/jni/memcpy_wrap.c to /build/Arc/arc-core/build/target/native/linux64/memcpy_wrap.c
   [delete] Deleting /build/Arc/arc-core/build/target/native/linux64/arc_audio_Soloud.cpp
   [delete] Deleting /build/Arc/arc-core/build/target/native/linux64/arc_graphics_Pixmap.cpp
   [delete] Deleting /build/Arc/arc-core/build/target/native/linux64/arc_util_Buffers.cpp
   [delete] Deleting /build/Arc/arc-core/build/target/native/linux64/memcpy_wrap.c

compile:
    [mkdir] Skipping /build/Arc/arc-core/build/target/native/linux64 because it already exists.
    [apply] Current OS is Linux
    [apply] arc_audio_Soloud.cpp added as arc_audio_Soloud.o doesn't exist.
    [apply] arc_graphics_Pixmap.cpp added as arc_graphics_Pixmap.o doesn't exist.
    [apply] arc_util_Buffers.cpp added as arc_util_Buffers.o doesn't exist.
    [apply] /build/Arc/arc-core/jni/soloud/src/audiosource/wav/dr_flac.h skipped - don't know how to handle it
    [apply] soloud/src/audiosource/wav/dr_impl.cpp added as soloud/src/audiosource/wav/dr_impl.o doesn't exist.
    [apply] /build/Arc/arc-core/jni/soloud/src/audiosource/wav/dr_mp3.h skipped - don't know how to handle it
    [apply] /build/Arc/arc-core/jni/soloud/src/audiosource/wav/dr_wav.h skipped - don't know how to handle it
    [apply] soloud/src/audiosource/wav/soloud_wav.cpp added as soloud/src/audiosource/wav/soloud_wav.o doesn't exist.
    [apply] soloud/src/audiosource/wav/soloud_wav_ogg.cpp added as soloud/src/audiosource/wav/soloud_wav_ogg.o doesn't exist.
    [apply] soloud/src/audiosource/wav/soloud_wavstream.cpp added as soloud/src/audiosource/wav/soloud_wavstream.o doesn't exist.
    [apply] soloud/src/audiosource/wav/soloud_wavstream_ogg.cpp added as soloud/src/audiosource/wav/soloud_wavstream_ogg.o doesn't exist.
    [apply] /build/Arc/arc-core/jni/soloud/src/audiosource/wav/stb_vorbis.c skipped - don't know how to handle it
    [apply] /build/Arc/arc-core/jni/soloud/src/audiosource/wav/stb_vorbis.h skipped - don't know how to handle it
    [apply] soloud/src/backend/miniaudio/soloud_miniaudio.cpp added as soloud/src/backend/miniaudio/soloud_miniaudio.o doesn't exist.
    [apply] soloud/src/core/soloud.cpp added as soloud/src/core/soloud.o doesn't exist.
    [apply] soloud/src/core/soloud_audiosource.cpp added as soloud/src/core/soloud_audiosource.o doesn't exist.
    [apply] soloud/src/core/soloud_bus.cpp added as soloud/src/core/soloud_bus.o doesn't exist.
    [apply] soloud/src/core/soloud_core_3d.cpp added as soloud/src/core/soloud_core_3d.o doesn't exist.
    [apply] soloud/src/core/soloud_core_basicops.cpp added as soloud/src/core/soloud_core_basicops.o doesn't exist.
    [apply] soloud/src/core/soloud_core_faderops.cpp added as soloud/src/core/soloud_core_faderops.o doesn't exist.
    [apply] soloud/src/core/soloud_core_filterops.cpp added as soloud/src/core/soloud_core_filterops.o doesn't exist.
    [apply] soloud/src/core/soloud_core_getters.cpp added as soloud/src/core/soloud_core_getters.o doesn't exist.
    [apply] soloud/src/core/soloud_core_setters.cpp added as soloud/src/core/soloud_core_setters.o doesn't exist.
    [apply] soloud/src/core/soloud_core_voicegroup.cpp added as soloud/src/core/soloud_core_voicegroup.o doesn't exist.
    [apply] soloud/src/core/soloud_core_voiceops.cpp added as soloud/src/core/soloud_core_voiceops.o doesn't exist.
    [apply] soloud/src/core/soloud_fader.cpp added as soloud/src/core/soloud_fader.o doesn't exist.
    [apply] soloud/src/core/soloud_fft.cpp added as soloud/src/core/soloud_fft.o doesn't exist.
    [apply] soloud/src/core/soloud_fft_lut.cpp added as soloud/src/core/soloud_fft_lut.o doesn't exist.
    [apply] soloud/src/core/soloud_file.cpp added as soloud/src/core/soloud_file.o doesn't exist.
    [apply] soloud/src/core/soloud_filter.cpp added as soloud/src/core/soloud_filter.o doesn't exist.
    [apply] soloud/src/core/soloud_misc.cpp added as soloud/src/core/soloud_misc.o doesn't exist.
    [apply] soloud/src/core/soloud_queue.cpp added as soloud/src/core/soloud_queue.o doesn't exist.
    [apply] soloud/src/core/soloud_thread.cpp added as soloud/src/core/soloud_thread.o doesn't exist.
    [apply] soloud/src/filter/soloud_bassboostfilter.cpp added as soloud/src/filter/soloud_bassboostfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_biquadresonantfilter.cpp added as soloud/src/filter/soloud_biquadresonantfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_dcremovalfilter.cpp added as soloud/src/filter/soloud_dcremovalfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_echofilter.cpp added as soloud/src/filter/soloud_echofilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_eqfilter.cpp added as soloud/src/filter/soloud_eqfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_fftfilter.cpp added as soloud/src/filter/soloud_fftfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_flangerfilter.cpp added as soloud/src/filter/soloud_flangerfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_freeverbfilter.cpp added as soloud/src/filter/soloud_freeverbfilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_lofifilter.cpp added as soloud/src/filter/soloud_lofifilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_robotizefilter.cpp added as soloud/src/filter/soloud_robotizefilter.o doesn't exist.
    [apply] soloud/src/filter/soloud_waveshaperfilter.cpp added as soloud/src/filter/soloud_waveshaperfilter.o doesn't exist.
    [apply] Executing 'g++' with arguments:
    [apply] '-DWITH_MINIAUDIO'
    [apply] '-c'
    [apply] '-Wall'
    [apply] '-O2'
    [apply] '-mfpmath=sse'
    [apply] '-msse'
    [apply] '-fmessage-length=0'
    [apply] '-m64'
    [apply] '-fPIC'
    [apply] '-Ijni-headers'
    [apply] '-Ijni-headers/linux'
    [apply] '-I.'
    [apply] '-Isoloud/include'
    [apply] '/build/Arc/arc-core/jni/arc_audio_Soloud.cpp'
    [apply] '-o'
    [apply] '/build/Arc/arc-core/build/target/native/linux64/arc_audio_Soloud.o'
    [apply] 
    [apply] The ' characters around the executable and arguments are
    [apply] not part of the command.
    [apply] g++: error: unrecognized command-line option '-mfpmath=sse'
    [apply] g++: error: unrecognized command-line option '-msse'
    [apply] g++: error: unrecognized command-line option '-m64'

BUILD FAILED
/build/Arc/arc-core/jni/build-linux64.xml:122: apply returned: 1
	at org.apache.tools.ant.taskdefs.ExecTask.runExecute(ExecTask.java:675)
	at org.apache.tools.ant.taskdefs.ExecuteOn.runExec(ExecuteOn.java:410)
	at org.apache.tools.ant.taskdefs.ExecTask.execute(ExecTask.java:527)
	at org.apache.tools.ant.UnknownElement.execute(UnknownElement.java:299)
	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
	at org.apache.tools.ant.dispatch.DispatchUtils.execute(DispatchUtils.java:99)
	at org.apache.tools.ant.Task.perform(Task.java:350)
	at org.apache.tools.ant.Target.execute(Target.java:449)
	at org.apache.tools.ant.Target.performTasks(Target.java:470)
	at org.apache.tools.ant.Project.executeSortedTargets(Project.java:1401)
	at org.apache.tools.ant.Project.executeTarget(Project.java:1374)
	at org.apache.tools.ant.helper.DefaultExecutor.executeTargets(DefaultExecutor.java:41)
	at org.apache.tools.ant.Project.executeTargets(Project.java:1264)
	at org.apache.tools.ant.Main.runBuild(Main.java:818)
	at org.apache.tools.ant.Main.startAnt(Main.java:223)
	at org.apache.tools.ant.launch.Launcher.run(Launcher.java:284)
	at org.apache.tools.ant.launch.Launcher.main(Launcher.java:101)

Total time: 0 seconds

> Task :arc-core:jnigenBuildLinux64 FAILED
Executing '[ant, -f, /build/Arc/arc-core/jni/build-linux64.xml, -Drelease=true, clean, postcompile, -v]'

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':arc-core:jnigenBuildLinux64'.
> Ant execution for build-linux64.xml failed.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 15s
6 actionable tasks: 5 executed, 1 up-to-date
```
## Additional context

https://github.com/NixOS/nixpkgs/pull/355174 looks like it could be related.

## Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.163, NixOS, 24.11 (Vicuna), 24.11.20240723.2874fc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/home/tomodachi94/nixpkgs` (checked out to `1cbb18a94ad1c9066343b098edcbfd165f5fad1d`)

## Notify maintainers

@chkno, @fgaz, @thekostins are listed as maintainers.

@Bot-wxt1221 submitted a fix for something related: https://github.com/NixOS/nixpkgs/pull/355174

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357501
