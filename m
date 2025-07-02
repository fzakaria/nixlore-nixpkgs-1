From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.3.7 -> 2.4.0
Date: Wed, 02 Jul 2025 12:28:34 +0000
Message-ID: <421744.c3027691914@nixpkgs.nixlore.dev>
In-Reply-To: <421744@nixpkgs.nixlore.dev>
References: <421744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421744#issuecomment-3027691914
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421744`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16022712946

---
### `x86_64-linux` (sandbox = true)

  :x: 11 packages failed to build:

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

deno
<pre>  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: final link failed: No space left on device
          collect2: error: ld returned 1 exit status

error: could not compile `deno_broadcast_channel` (lib test) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `deno_cache` (lib test) due to 1 previous error
error: linking with `/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/cc" "-m64" "/build/rustctQBH59/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/{libnix-cf8b5e6937a3a8be.rlib,libos_pipe-3533b009aba682c0.rlib}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libtest-*,libgetopts-*,libunicode_width-*,librustc_std_workspace_std-*}.rlib" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/{libonce_cell-7858c3983b3e3947.rlib,libfs3-43c6820cf734512b.rlib,libdeno_core-828ab9cf38d1e3f9.rlib,libbincode-3757e40f9905903d.rlib,libdeno_core_icudata-dbde2b18f200fd51.rlib,libaz-9de27406945d9db3.rlib,libstatic_assertions-c1bf15804efa9289.rlib,libdeno_path_util-93e7c19f8a36d3c7.rlib,libsys_traits-1ec6553198407c7a.rlib,libfiletime-51e79e21bc4c4993.rlib,libanyhow-96b780126084fc7b.rlib,libcooked_waker-f3c3ac69e309aca2.rlib,libsourcemap-621bd6e160f7b0bc.rlib,libbase64_simd-9c22c7fb65359b57.rlib,liboutref-79ae534846b6aae2.rlib,libvsimd-176041b32b63419e.rlib,libunicode_id_start-7d88d1444c548884.rlib,libdata_encoding-2e0a2911159d5100.rlib,libif_chain-5ab69efa406de93c.rlib,libbitvec-878b94f205dda332.rlib,libwyz-dc16f0b292d20226.rlib,libtap-c11010eaa9472b79.rlib,libradium-f7dea95c97507ca1.rlib,libfunty-f0ed479fc159f2be.rlib,librustc_hash-4cdf604ccc112158.rlib,libdebugid-1b4166acf3c3899f.rlib,libuuid-3c8940aabbc0733c.rlib,libsha1_smol-e8706ff1672070cd.rlib,libdeno_unsync-58f87e0ccfdd628c.rlib,libwasm_dep_analyzer-ad8f6e94a44de6f2.rlib,libserde_v8-35e039e4d42e83b4.rlib,libthiserror-7ed6c2d839352e2a.rlib,libnum_bigint-68876322c3e0da33.rlib,librand-eebfd180e9eaa607.rlib,librand_chacha-890091dcb71a3f55.rlib,libppv_lite86-1c4ecbd2e1bdc15c.rlib,librand_core-1ebf45e0490a8c78.rlib,libgetrandom-9d63a14c39906bb1.rlib,libnum_integer-bf511939ba7143b9.rlib,libnum_traits-a6373dd965955c5a.rlib,libcapacity_builder-6f82998b102630ad.rlib,libhipstr-57167bfd698c7f7a.rlib,libserde_bytes-22344e913ed9007c.rlib,libsptr-17003fcb25ef8206.rlib,libecow-d72f12703f1d3bde.rlib,libv8-7f32469905098641.rlib,libbitflags-c8ddbaaf3c0aba13.rlib,libpin_project-2ea36f6738d090b5.rlib,libfutures-7f6a68c9f78813cf.rlib,libfutures_executor-f8c3c82155fb25b8.rlib,libfutures_util-066b976dcb6cdccf.rlib,libfutures_io-b9846f87432f696d.rlib,libslab-cfcb3b86a83f8363.rlib,libfutures_channel-de823f8460a5566a.rlib,libfutures_sink-23862dbe941e8bad.rlib,libfutures_task-d19c1f54cf436fe8.rlib,libpin_utils-baa72b188dba6264.rlib,libfutures_core-fd61824ef97b8eac.rlib,libdeno_error-b8317023a8b22a42.rlib,libtokio-6e17ccc6dc171b73.rlib,libsignal_hook_registry-a2855e8337eb0113.rlib,libsocket2-2ae43f430f87073a.rlib,libbytes-67c38decf6b6b9a7.rlib,libmio-c00798bf49f0efbb.rlib,liblog-08e6536494878f91.rlib,libpin_project_lite-6918955bc52ae168.rlib,liburl-17bec0786b5c59e4.rlib,libidna-30f5eadd4b622b3b.rlib,libidna_adapter-91d6c39bf89200d1.rlib,libicu_normalizer-b37405bba99f7277.rlib,libicu_normalizer_data-a5cba9079c965e9a.rlib,libwrite16-f3b80c6f2290357a.rlib,libutf8_iter-c3d66eb97abd57e0.rlib,libutf16_iter-9e46250bf71fe5f7.rlib,libicu_properties-5885d0f9acd40e43.rlib,libicu_properties_data-979f4dfaf8dbf2c4.rlib,libicu_locid_transform-1d27f1cb7ca557c8.rlib,libicu_locid_transform_data-1b3e71c7b02e1fd1.rlib,libicu_collections-e107ffcc49ae8806.rlib,libicu_provider-fe2a22e40e26e7db.rlib,libicu_locid-79199bbe56803300.rlib,liblitemap-ef89a3451cfda938.rlib,libtinystr-a4654d30fb99fda7.rlib,libzerovec-6105578261f1e2fe.rlib,libwriteable-3359062434a581ef.rlib,libyoke-24ee267c7aee7316.rlib,libzerofrom-798e6f5fe2087590.rlib,libstable_deref_trait-4b0ed1cf3ecec38d.rlib,libform_urlencoded-ab7ef2e4fe8da5e3.rlib,libpercent_encoding-1d48ffed18a2b842.rlib,libserde_json-de4628089f826a98.rlib,libmemchr-a1275129045ba785.rlib,libryu-a14df1314feb72eb.rlib,libitoa-7e3919e7710ae1ab.rlib,libindexmap-373e92b31b366604.rlib,libhashbrown-b834a89bedf9d6fb.rlib,libfoldhash-d3fa78875675e717.rlib,libequivalent-5fc764938624acc2.rlib,liballocator_api2-ec23195cf5c57374.rlib,libserde-b0066b291c5bf173.rlib,libparking_lot-bd7cf5f9cbdc2246.rlib,libparking_lot_core-e2faa18769686d93.rlib,liblibc-f2d92e5439bca1d5.rlib,libcfg_if-673a7b1bbda02485.rlib,libsmallvec-5fc774a0f094bfae.rlib,liblock_api-0e3c65b373e62628.rlib,libscopeguard-f9a37fb7702b8f75.rlib,libbit_set-9012f10fcb301978.rlib,libbit_vec-f1ee30808265e8ca.rlib}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,libcfg_if-*,liblibc-*,liballoc-*,librustc_std_workspace_core-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/rustctQBH59/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/gn_out/obj" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/deno_io-edf153b5b377cb03" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: final link failed: No space left on device
          collect2: error: ld returned 1 exit status

error: could not compile `deno_io` (lib test) due to 1 previous error
error: No space left on device (os error 28)

error: could not compile `deno_config` (lib test) due to 1 previous error</pre>

---
### `aarch64-linux` (sandbox = true)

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
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `x86_64-darwin`

deno
<pre>[dir_test 001.97]
[dir_test 001.97] dirCwdError => ./tests/unit/dir_test.ts:20:6
[dir_test 001.97]
[dir_test 001.97] FAILED | 3 passed | 1 failed (12ms)
[dir_test 001.97]
[dir_test 001.98] error: Test failed

thread 'js_unit_tests::dir_test' panicked at tests/integration/js_unit_tests.rs:230:3:
assertion `left == right` failed: Deno should have exited cleanly
  left: Some(0)
 right: Some(1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    js_unit_tests::dir_test

test result: FAILED. 773 passed; 1 failed; 10 ignored; 0 measured; 53 filtered out; finished in 439.72s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `aarch64-darwin`

deno
<pre>[dgram_test 001.61]
[dgram_test 001.61] FAILED | 1 passed | 2 failed (43ms)
[dgram_test 001.61]
[dgram_test 001.62] error: Test failed

thread 'node_unit_tests::dgram_test' panicked at tests/integration/node_unit_tests.rs:194:3:
assertion `left == right` failed: Deno should have exited cleanly
  left: Some(0)
 right: Some(1)

failures:
    inspector::inspector_with_ts_files
    js_unit_tests::http_test
    js_unit_tests::tls_sni_test
    node_unit_tests::dgram_test

test result: FAILED. 770 passed; 4 failed; 10 ignored; 0 measured; 53 filtered out; finished in 337.43s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>
