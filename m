From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 15:19:34 +0000
Message-ID: <416177.c2980797002@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2980797002
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416177`
Commit: `876eab68fc5c052477bc9063df223f6344750c94`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- denort

  :white_check_mark: 11 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- windmill

---

Error logs: `x86_64-linux`

denort
<pre>   Compiling env_logger v0.11.6
   Compiling libsui v0.10.0
warning: `deno_runtime` (lib) generated 1 warning
   Compiling deno_snapshots v0.22.0 (/build/source/cli/snapshot)
   Compiling denort v2.3.6 (/build/source/cli/rt)
    Finished `release` profile [optimized + debuginfo] target(s) in 42m 58s
/build/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 43 minutes 0 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
/build/source/cli/rt /build/source
cargoCheckHook flags: -j 16 --profile release --target x86_64-unknown-linux-gnu --offline --test integration_tests -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests::http_test --skip=node_unit_tests::http2_test --skip=node_unit_tests::net_test --skip=node_unit_tests::tls_test --skip=npm::lock_file_lock_write --skip=js_unit_tests::webgpu_test --skip=js_unit_tests::jupyter_test --skip=specs::permission::proc_self_fd --skip=init::init_subcommand_serve --skip=serve::deno_serve_parallel --skip=js_unit_tests::stat_test --skip=repl::pty_complete_imports_no_panic_empty_specifier
error: no test target named `integration_tests`.
Available test targets:
    integration
</pre>
