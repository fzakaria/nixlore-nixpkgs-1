From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 08 Jun 2025 13:00:07 +0000
Message-ID: <394440.c2954059073@nixpkgs.nixlore.dev>
In-Reply-To: <394440@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#issuecomment-2954059073
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394440`
Commit: `c5d94b9de229a7683db8705a5f95ffe3c21d2b1b`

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
<pre>2025-06-08T13:00:06.041+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4104bbe4-079c-4689-982a-a1a593fa5991,javaHome=/nix/store/skkjhg37740s304q0cx492158gqcg44g-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.JVK7YCX3T3/daemon,pid=96823,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.Br3OJeZajL/keystore,-Djavax.net.ssl.trustStorePassword=E2SSIUI6WUCKIQBQ,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T13:00:06.045+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [645c61aa-1edc-421b-9921-9b564446c52a port:61434, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4104bbe4-079c-4689-982a-a1a593fa5991,javaHome=/nix/store/skkjhg37740s304q0cx492158gqcg44g-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.JVK7YCX3T3/daemon,pid=96823,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-0/tmp.Br3OJeZajL/keystore,-Djavax.net.ssl.trustStorePassword=E2SSIUI6WUCKIQBQ,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T13:00:06.056+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T13:00:06.063+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T13:00:06.067+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T13:00:06.069+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T13:00:06.070+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T13:00:06.074+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T13:00:06.075+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-06-08T13:00:06.076+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-06-08T13:00:06.091+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-06-08T13:00:06.105+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-06-08T13:00:06.106+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>

---

Error logs: `aarch64-darwin`

gradle-dependency-tree-diff
<pre>2025-06-08T12:59:42.833+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [7a1a3b1b-c741-4a17-ba00-725b83bbd84d port:61433, addresses:[localhost/127.0.0.1]].
2025-06-08T12:59:42.844+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Sun Jun 08 12:59:42 UTC 2025, with address: [7a1a3b1b-c741-4a17-ba00-725b83bbd84d port:61433, addresses:[localhost/127.0.0.1]]
2025-06-08T12:59:42.844+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [7a1a3b1b-c741-4a17-ba00-725b83bbd84d port:61433, addresses:[localhost/127.0.0.1]]
2025-06-08T12:59:42.845+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=298d6892-d959-488b-927e-a8eeae0a2b96,javaHome=/nix/store/v1kpn95454ni5hxagda0kn9xcs0qlz3x-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-1/tmp.ETkGI71GaH/daemon,pid=96691,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-1/tmp.x2JCU2swTK/keystore,-Djavax.net.ssl.trustStorePassword=S6OP7OWEIBKUQXDZ,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T12:59:42.846+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [7a1a3b1b-c741-4a17-ba00-725b83bbd84d port:61433, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=298d6892-d959-488b-927e-a8eeae0a2b96,javaHome=/nix/store/v1kpn95454ni5hxagda0kn9xcs0qlz3x-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-1/tmp.ETkGI71GaH/daemon,pid=96691,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-gradle-dependency-tree-diff-1.2.1.drv-1/tmp.x2JCU2swTK/keystore,-Djavax.net.ssl.trustStorePassword=S6OP7OWEIBKUQXDZ,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-08T12:59:42.898+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T12:59:42.923+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T12:59:42.927+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T12:59:42.930+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-08T12:59:42.931+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-08T12:59:42.935+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-08T12:59:42.936+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-06-08T12:59:42.937+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>
