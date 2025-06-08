From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 08 Jun 2025 12:11:23 +0000
Message-ID: <394440.c2954013889@nixpkgs.nixlore.dev>
In-Reply-To: <394440@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#issuecomment-2954013889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394440`
Commit: `83a011dd205ad6a4d5f87cf165430f9c0a624444`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gradle-dependency-tree-diff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gradle-dependency-tree-diff

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gradle-dependency-tree-diff

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gradle-dependency-tree-diff

---

Error logs: `x86_64-darwin`

gradle-dependency-tree-diff
<pre>2025-06-08T12:11:03.137+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=45fec05b-87c1-42e5-9874-79e338aa85ae,javaHome=/nix/store/skkjhg37740s304q0cx492158gqcg44g-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.wdeFrSyOWJ/daemon,pid=85792,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.0LK0BCXdZO/keystore,-Djavax.net.ssl.trustStorePassword=KGWDLMZ6YROHRNAG,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T12:11:03.142+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [901e707c-a72a-46c8-a8c1-1984265cf8e9 port:60811, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=45fec05b-87c1-42e5-9874-79e338aa85ae,javaHome=/nix/store/skkjhg37740s304q0cx492158gqcg44g-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.wdeFrSyOWJ/daemon,pid=85792,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.0LK0BCXdZO/keystore,-Djavax.net.ssl.trustStorePassword=KGWDLMZ6YROHRNAG,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T12:11:03.165+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T12:11:03.174+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T12:11:03.181+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T12:11:03.191+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T12:11:03.193+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T12:11:03.199+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T12:11:03.200+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-06-08T12:11:03.204+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-06-08T12:11:03.244+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-06-08T12:11:03.262+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-06-08T12:11:03.264+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>

---

Error logs: `aarch64-darwin`

gradle-dependency-tree-diff
<pre>2025-06-08T12:11:14.003+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=25a1a66b-c3ce-4f80-9975-d2e4907fd279,javaHome=/nix/store/v1kpn95454ni5hxagda0kn9xcs0qlz3x-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.wS458tiirj/daemon,pid=86198,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.o9YDmEBhX4/keystore,-Djavax.net.ssl.trustStorePassword=535LGPZVFTFBPTU3,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T12:11:14.004+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [41936cd7-a2ae-4deb-aa52-8068f3340f91 port:60821, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=25a1a66b-c3ce-4f80-9975-d2e4907fd279,javaHome=/nix/store/v1kpn95454ni5hxagda0kn9xcs0qlz3x-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.wS458tiirj/daemon,pid=86198,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.o9YDmEBhX4/keystore,-Djavax.net.ssl.trustStorePassword=535LGPZVFTFBPTU3,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T12:11:14.010+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T12:11:14.012+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T12:11:14.013+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T12:11:14.014+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T12:11:14.015+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T12:11:14.017+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T12:11:14.017+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-06-08T12:11:14.019+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-06-08T12:11:14.024+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-06-08T12:11:14.026+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-06-08T12:11:14.026+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>
