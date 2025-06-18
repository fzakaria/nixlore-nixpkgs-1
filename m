From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [25.05] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Wed, 18 Jun 2025 20:58:11 +0000
Message-ID: <417755.c2985668012@nixpkgs.nixlore.dev>
In-Reply-To: <417755@nixpkgs.nixlore.dev>
References: <417755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417755#issuecomment-2985668012
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417755 --skip-package acl2`
Commit: `e0b955e9265a32199bab7a97da39e1c76fe7fc9d`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- ghidra-extensions.kaiju
- haskellPackages.copilot
- haskellPackages.copilot-verifier
- haskellPackages.copilot.doc
- isabelle
- isabelle-components.isabelle-linter
- key
- tlaps

  :white_check_mark: 86 packages built:

- alive2
- boogie (dotnetPackages.Boogie)
- circt
- circt.dev
- circt.lib
- cynthion
- cynthion.dist
- dafny
- fstar
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.copilot-language
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-libraries
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem
- haskellPackages.copilot-theorem.doc
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.rest-rewrite
- haskellPackages.z3
- haskellPackages.z3.doc
- libbap
- pony-corral
- ponyc
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.claripy
- python312Packages.claripy.dist
- python312Packages.deal
- python312Packages.deal-solver
- python312Packages.deal-solver.dist
- python312Packages.deal.dist
- python312Packages.icontract
- python312Packages.icontract.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.model-checker
- python312Packages.model-checker.dist
- z3.python (python312Packages.z3-solver)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.z3-solver (python313Packages.z3-solver.dev, python313Packages.z3-solver.lib, python313Packages.z3-solver.python)
- sail-riscv
- sby
- simbaplusplus
- ugarit
- vampire
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `aarch64-darwin`

ghidra-extensions.kaiju
<pre>2025-06-18T19:52:13.589+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=c8259a03-ae67-403a-a728-a575fc78b36d,javaHome=/nix/store/jmhshhi0720cwzilhl8amh7cqgc5x30n-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-kaiju-250417.drv-0/tmp.ZSh2HccfS9/daemon,pid=99974,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-kaiju-250417.drv-0/tmp.TjNT7pZ0es/keystore,-Djavax.net.ssl.trustStorePassword=4K5V6G7ZAYUKTS5J,-Duser.country=001,-Duser.language=en,-Duser.variant]
2025-06-18T19:52:13.590+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [fc19a567-1651-45c4-af7d-9848b05cdd6e port:58985, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=c8259a03-ae67-403a-a728-a575fc78b36d,javaHome=/nix/store/jmhshhi0720cwzilhl8amh7cqgc5x30n-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-kaiju-250417.drv-0/tmp.ZSh2HccfS9/daemon,pid=99974,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-kaiju-250417.drv-0/tmp.TjNT7pZ0es/keystore,-Djavax.net.ssl.trustStorePassword=4K5V6G7ZAYUKTS5J,-Duser.country=001,-Duser.language=en,-Duser.variant]
2025-06-18T19:52:13.597+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-18T19:52:13.601+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-18T19:52:13.602+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-18T19:52:13.604+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-18T19:52:13.605+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-18T19:52:13.609+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-18T19:52:13.610+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-06-18T19:52:13.611+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-06-18T19:52:13.618+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-06-18T19:52:13.619+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-06-18T19:52:13.620+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>

isabelle
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building isabelle setup
Building HOL heap
Started at Wed Jun 18 20:49:16 GMT 2025 (polyml-for-isabelle-2025_aarch64-darwin on darwin01)
ISABELLE_TOOL_JAVA_OPTIONS="-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m"
ISABELLE_BUILD_OPTIONS=""

ML_PLATFORM="aarch64-darwin"
ML_HOME="/nix/store/yd2bq9b1g2y62dzm5l09g5qnjbjr0q55-polyml-for-isabelle-2025/bin"
ML_SYSTEM="polyml-for-isabelle-2025"
ML_OPTIONS="--minheap 1000"

2025-06-18 20:49:16.692 java[32070:33925392] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>

key
<pre>2025-06-18T19:52:27.943+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Wed Jun 18 19:52:27 UTC 2025, with address: [67bf8670-5b7d-4150-88d6-1a67e5d923a4 port:58988, addresses:[localhost/127.0.0.1]]
2025-06-18T19:52:27.943+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [67bf8670-5b7d-4150-88d6-1a67e5d923a4 port:58988, addresses:[localhost/127.0.0.1]]
2025-06-18T19:52:27.944+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=29fa7e4c-60df-4568-8dc6-90b3ef5254b6,javaHome=/nix/store/jmhshhi0720cwzilhl8amh7cqgc5x30n-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-key-2.12.3.drv-0/tmp.3JvyVhqLeQ/daemon,pid=206,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-key-2.12.3.drv-0/tmp.U6OMiwsmjk/keystore,-Djavax.net.ssl.trustStorePassword=FTLDEEJOUQC26P4N,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-18T19:52:27.945+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [67bf8670-5b7d-4150-88d6-1a67e5d923a4 port:58988, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=29fa7e4c-60df-4568-8dc6-90b3ef5254b6,javaHome=/nix/store/jmhshhi0720cwzilhl8amh7cqgc5x30n-zulu-ca-jdk-21.0.4/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-key-2.12.3.drv-0/tmp.3JvyVhqLeQ/daemon,pid=206,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-key-2.12.3.drv-0/tmp.U6OMiwsmjk/keystore,-Djavax.net.ssl.trustStorePassword=FTLDEEJOUQC26P4N,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2025-06-18T19:52:27.954+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-18T19:52:27.959+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-18T19:52:27.960+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-18T19:52:27.963+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-06-18T19:52:27.964+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-06-18T19:52:27.966+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-06-18T19:52:27.967+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-06-18T19:52:27.968+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-06-18T19:52:27.992+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon----- End of the daemon log -----

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.</pre>
