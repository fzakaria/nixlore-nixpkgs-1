From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frida-python: 16.7.11 -> 17.2.11
Date: Wed, 23 Jul 2025 09:42:25 +0000
Message-ID: <425408.c3106743468@nixpkgs.nixlore.dev>
In-Reply-To: <425408@nixpkgs.nixlore.dev>
References: <425408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425408#issuecomment-3106743468
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425408`
Commit: `45d9c57e0c1ecb3b724d333bf47eeea75eb891b6`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- androguard (python313Packages.androguard)
- androguard.dist (python313Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- jadx
- jnitrace
- jnitrace.dist
- python312Packages.androguard
- python312Packages.androguard.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- androguard (python313Packages.androguard)
- androguard.dist (python313Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- jadx
- jnitrace
- jnitrace.dist
- python312Packages.androguard
- python312Packages.androguard.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

  :white_check_mark: 19 packages built:

- androguard (python313Packages.androguard)
- androguard.dist (python313Packages.androguard.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- jnitrace
- jnitrace.dist
- python312Packages.androguard
- python312Packages.androguard.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

  :white_check_mark: 19 packages built:

- androguard (python313Packages.androguard)
- androguard.dist (python313Packages.androguard.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- jnitrace
- jnitrace.dist
- python312Packages.androguard
- python312Packages.androguard.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---

Error logs: `x86_64-darwin`

jadx
<pre>2025-07-23T09:42:01.136+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=46851819-3e2a-44e6-9156-2aafd3739abc,javaHome=/nix/store/i2sk2wd1jg48c0d0zzmh9pb5dvkairsq-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.cG4UZMa5Mg/daemon,pid=75513,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.twPXMSlIlm/keystore,-Djavax.net.ssl.trustStorePassword=HKUDU5KQUJIL4UFR,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-07-23T09:42:01.137+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [9e5edc71-4419-40ea-a844-a1ba68cb3bdc port:50575, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=46851819-3e2a-44e6-9156-2aafd3739abc,javaHome=/nix/store/i2sk2wd1jg48c0d0zzmh9pb5dvkairsq-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.cG4UZMa5Mg/daemon,pid=75513,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.twPXMSlIlm/keystore,-Djavax.net.ssl.trustStorePassword=HKUDU5KQUJIL4UFR,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-07-23T09:42:01.141+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-23T09:42:01.143+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-23T09:42:01.144+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-23T09:42:01.146+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-23T09:42:01.147+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-23T09:42:01.148+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-23T09:42:01.149+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-07-23T09:42:01.149+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-07-23T09:42:01.162+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-07-23T09:42:01.163+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-07-23T09:42:01.163+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>

---

Error logs: `aarch64-darwin`

jadx
<pre>2025-07-23T09:42:10.043+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=8dcf7384-ed49-4b80-997d-e4cc587317a4,javaHome=/nix/store/yalbla082vfn6rzhxlcha6qzik08kilx-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.xLyJSxGfdW/daemon,pid=75621,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.WMrbAflxK8/keystore,-Djavax.net.ssl.trustStorePassword=PK6BK3XAK2HOKAU4,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-07-23T09:42:10.043+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [c585b851-e09a-4a58-94b4-8deb75bf1834 port:50578, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=8dcf7384-ed49-4b80-997d-e4cc587317a4,javaHome=/nix/store/yalbla082vfn6rzhxlcha6qzik08kilx-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.xLyJSxGfdW/daemon,pid=75621,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-jadx-1.5.0.drv-0/tmp.WMrbAflxK8/keystore,-Djavax.net.ssl.trustStorePassword=PK6BK3XAK2HOKAU4,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-07-23T09:42:10.046+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-23T09:42:10.047+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-23T09:42:10.047+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-23T09:42:10.047+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-07-23T09:42:10.048+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-07-23T09:42:10.048+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-07-23T09:42:10.048+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-07-23T09:42:10.049+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-07-23T09:42:10.052+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-07-23T09:42:10.052+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-07-23T09:42:10.052+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>
