From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPgrxExtension: force pinning cargo-pgrx
Date: Mon, 07 Jul 2025 14:05:00 +0000
Message-ID: <423140.c3045336870@nixpkgs.nixlore.dev>
In-Reply-To: <423140@nixpkgs.nixlore.dev>
References: <423140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423140#issuecomment-3045336870
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423140`
Commit: `86efb7f659f0fe661a6cd6344950f27c63c1658e`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- postgresql18Packages.pgvectorscale
- postgresql18Packages.pgx_ulid
- postgresql18Packages.timescaledb_toolkit
- postgresql18Packages.vectorchord

  :white_check_mark: 24 packages built:

- cargo-pgrx
- cargo-pgrx_0_12_0_alpha_1
- cargo-pgrx_0_12_6
- cargo-pgrx_0_14_1
- postgresql13Packages.pgvectorscale
- postgresql13Packages.vectorchord
- postgresql14Packages.pgvecto-rs
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.vectorchord
- postgresql15Packages.pgvecto-rs
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql15Packages.vectorchord
- postgresql16Packages.pgvecto-rs
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql16Packages.vectorchord
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql17Packages.timescaledb_toolkit)
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- postgresql18Packages.pgvectorscale
- postgresql18Packages.pgx_ulid
- postgresql18Packages.timescaledb_toolkit
- postgresql18Packages.vectorchord

  :white_check_mark: 24 packages built:

- cargo-pgrx
- cargo-pgrx_0_12_0_alpha_1
- cargo-pgrx_0_12_6
- cargo-pgrx_0_14_1
- postgresql13Packages.pgvectorscale
- postgresql13Packages.vectorchord
- postgresql14Packages.pgvecto-rs
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.vectorchord
- postgresql15Packages.pgvecto-rs
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql15Packages.vectorchord
- postgresql16Packages.pgvecto-rs
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql16Packages.vectorchord
- postgresqlPackages.pgvectorscale (postgresql17Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql17Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql17Packages.timescaledb_toolkit)
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- cargo-pgrx
- cargo-pgrx_0_12_0_alpha_1
- cargo-pgrx_0_12_6
- cargo-pgrx_0_14_1

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- cargo-pgrx
- cargo-pgrx_0_12_0_alpha_1
- cargo-pgrx_0_12_6
- cargo-pgrx_0_14_1

---

Error logs: `x86_64-linux`

postgresql18Packages.pgvectorscale
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/blmwvrd85j3pcnqs9ycb0vcrbm1kbajn-add-Cargo.lock.patch
patching file Cargo.lock
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgvectorscale-0.7.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.pgx_ulid
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgx_ulid-0.2.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.timescaledb_toolkit
<pre>unpackPhase completed in 3 minutes 18 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.21.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.vectorchord
<pre>applying patch /nix/store/mq88b69hwbwck1rwysfdsng8v579yynr-0003-select_unpredictable-on-bool.diff
patching file crates/algorithm/src/operator.rs
patching file crates/simd/src/rotate.rs
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/vectorchord-0.4.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init --pg17 <PG17>

For more information, try '--help'.</pre>

---

Error logs: `aarch64-linux`

postgresql18Packages.pgvectorscale
<pre>@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/blmwvrd85j3pcnqs9ycb0vcrbm1kbajn-add-Cargo.lock.patch
patching file Cargo.lock
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgvectorscale-0.7.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.pgx_ulid
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgx_ulid-0.2.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.timescaledb_toolkit
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.21.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

postgresql18Packages.vectorchord
<pre>applying patch /nix/store/mq88b69hwbwck1rwysfdsng8v579yynr-0003-select_unpredictable-on-bool.diff
patching file crates/algorithm/src/operator.rs
patching file crates/simd/src/rotate.rs
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/vectorchord-0.4.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init --pg17 <PG17>

For more information, try '--help'.</pre>

---

PG18 failures expected at this point.
