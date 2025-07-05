From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.50.0 -> 0.50.1
Date: Sat, 05 Jul 2025 04:03:00 +0000
Message-ID: <422595.c3037876541@nixpkgs.nixlore.dev>
In-Reply-To: <422595@nixpkgs.nixlore.dev>
References: <422595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422595#issuecomment-3037876541
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422595`
Commit: `33cc33d92ba076753a254dc7878235ace25dd782`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `x86_64-darwin`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `aarch64-darwin`

  :x: 13 packages failed to build:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---

Error logs: `aarch64-darwin`

dprint
<pre>  = note:  "/nix/store/1g645wydyvns7dy8gy27dq0n3rbkd712-clang-wrapper-19.1.7/bin/cc" "/private/tmp/nix-build-dprint-0.50.1.drv-0/rustcbaJazq/symbols.o" "<17 object files omitted>" "/private/tmp/nix-build-dprint-0.50.1.drv-0/source/target/aarch64-apple-darwin/release/deps/{libureq-75144ba983e54e23.rlib,libsocks-b50e15e958bec297.rlib,libtwox_hash-0914cc2362a31188.rlib,librand-da0adf1719028cbd.rlib,librand_chacha-295a2a47fd67358b.rlib,librand_core-da79766e093bbd80.rlib,libzip-3350a42f809ae760.rlib,libxz2-0a35b3ec76aefa0b.rlib,liblzma_sys-05dbc5046e9570d2.rlib,libdeflate64-e12f5323ac1e4b02.rlib,libpbkdf2-8363113c9a4f1eb1.rlib,libzstd-fc497bcbb9fec1a0.rlib,libzstd_safe-ffe2a33bc9999c18.rlib,libzstd_sys-7991f892b6f70992.rlib,libzopfli-d06bac90811f16dc.rlib,libsimd_adler32-b66bf1688091db21.rlib,liblockfree_object_pool-156d281797005bae.rlib,libbzip2-4395754f9646b4d9.rlib,libbzip2_sys-5f10784ee1c219cb.rlib,libtime-0eb36dd03a0b0390.rlib,libtime_core-99f96b88f56254ce.rlib,libnum_conv-cb1e631e69b6365a.rlib,libderanged-11c1efad60eaf46d.rlib,libpowerfmt-5d281863fe2a6763.rlib,liblzma_rs-685b2a2131f392e5.rlib,libcrc-91d32817f8c87cfb.rlib,libcrc_catalog-21448b9aeb27cac8.rlib,libaes-e98a615b6270fc3a.rlib,libcipher-cf780f5c766d0f50.rlib,libinout-2bdb28f44afa1a1b.rlib,libsha1-f8dcb2dd381acabd.rlib,libhmac-a07866b051c1672c.rlib,libconstant_time_eq-2003ccbee8e1f428.rlib,librustls_native_certs-db34f391641d4a59.rlib,librustls_pemfile-55b12d37e0fc10c4.rlib,libbase64-77d328838831633d.rlib,libsecurity_framework-ad095e98c017d6fd.rlib,libsecurity_framework_sys-8eb58a80fbd04a3e.rlib,libcore_foundation-d8853587cac0bf2b.rlib,libcore_foundation_sys-6280c02f237d7e13.rlib,libwebpki_roots-6657eb81becdcc46.rlib,libclap_complete-7b0c313cd5b8705b.rlib,libdunce-5a141981cef982fd.rlib,libdirs-eca97b44726270a4.rlib,libdirs_sys-f22d453e184a7ee1.rlib,liboption_ext-3685dfab869e7126.rlib,librand-d7353e217ce0a73a.rlib,librand_chacha-72ba00a3504b624f.rlib,libppv_lite86-f1a8bce6bcdf4a78.rlib,librand_core-fa664b340339c519.rlib,libgetrandom-d9ea920727fc2739.rlib,libipnet-e2125f7a8b71e8ea.rlib,libconsole_static_text-36fa7852f9863791.rlib,libvte-c3eb2d430b60c227.rlib,libarrayvec-80d6b364f8242bdd.rlib,libunicode_width-ab9793fe9b33e3b0.rlib,libfs3-6cc9083fb39829f7.rlib,libignore-7c39993cc0c0b509.rlib,libwalkdir-cb46cb97a3ec590c.rlib,libsame_file-e61d17739bf832a3.rlib,libglobset-53363e8aeaf8bad7.rlib,libregex_automata-8ddd426e9f9da9c2.rlib,libregex_syntax-91cf55dfa22cfd91.rlib,libbstr-2bd531662a16da40.rlib,libaho_corasick-848f3e4e3687bf2b.rlib,libsimilar-f3b5468fd31a1755.rlib,librustls-055cb7be4b4d4d5c.rlib,libwebpki-6a7ec366a42946bb.rlib,libring-85537f5e77e0ea05.rlib,libgetrandom-0093c8f073bac01c.rlib,libspin-9d5c3e829deb0ce1.rlib,libuntrusted-b39bb6dbae377e84.rlib,librustls_pki_types-fdda04a67d212797.rlib,libzeroize-ffa10ef583bef073.rlib,libwasmer-8f83d7f2e3422414.rlib,libderive_more-9db8287ccdb34c95.rlib,libwat-8735e13c6a6e2ef2.rlib,libwast-b3d7eb0622340956.rlib,libwasm_encoder-098850bc990e93d3.rlib,libleb128-171ba2f78e754194.rlib,libwasmer_compiler_cranelift-1d42b2d647b41cd5.rlib,libitertools-0997f455f19d109c.rlib,libcranelift_frontend-23a8dea2b906cf81.rlib,librayon-e1e83257c862a878.rlib,librayon_core-19f2cfefa8fc15bf.rlib,libcrossbeam_deque-08fa6a26f57b73b1.rlib,libcrossbeam_epoch-7747e0716bafae31.rlib,libeither-6bf18fbc70f959cd.rlib,libcranelift_codegen-a35cb85cdd3effec.rlib,libcranelift_codegen_shared-c2dbbdecbaa4c1af.rlib,libregalloc2-a3c407fe54eba8af.rlib,libslice_group_by-babf28f353796b21.rlib,libhashbrown-81f49d243f4aaa58.rlib,librustc_hash-c39633b0cf8298e3.rlib,libgimli-dff0857236ad960c.rlib,libfallible_iterator-a11a63099f8612d2.rlib,libcranelift_control-ac285b3f631f2b51.rlib,libarbitrary-2d6bedafdc650ef7.rlib,libcranelift_bforest-8583ef31d224fa66.rlib,libcranelift_entity-adffde1ea2721c31.rlib,libcranelift_bitset-212f14b0ed3eae39.rlib,libwasmer_compiler-3a345d16ab2081dc.rlib,libwasmparser-5c78956ad33bb022.rlib,libself_cell-32d98e32e0bbac33.rlib,libobject-abbb3d6bbbcfd56d.rlib,libruzstd-8c01928927f9a5f0.rlib,libtwox_hash-10027cf132d2b71d.rlib,libstatic_assertions-82e4539e696e719a.rlib,libbyteorder-30c8e82b8bbb1357.rlib,libflate2-b523df63e6b20a33.rlib,libminiz_oxide-55913697bab8dd52.rlib,libadler2-9edcbe72a03952d3.rlib,libcrc32fast-9b3325292377a61e.rlib,libshared_buffer-3554af9980f29e9c.rlib,libmemmap2-eb3cc06879fa78cb.rlib,libwasmer_vm-143140298958651e.rlib,libcrossbeam_queue-ec562947bf35c8d8.rlib,libregion-c01d5cda6f5b4a90.rlib,liblibunwind-ee862728cd4aadd4.rlib,libmach2-0a20567258c8b666.rlib,libcorosensei-7d7c5d925f5254f4.rlib,libbacktrace-fdba452ae0ecf78b.rlib,libobject-3673245f60a4d7d9.rlib,libaddr2line-37bb4d09e94d646b.rlib,libgimli-9a545772a5731d5d.rlib,librustc_demangle-e780cc904f99d05d.rlib,libfnv-627cd71f9286e641.rlib,libdashmap-40e5cccd4f299970.rlib,libmemoffset-5c6f34d7df7b5dc8.rlib,libwasmer_types-8ee5accc4fb749f6.rlib,libxxhash_rust-a2faab986b7744f4.rlib,libhex-cc46a4c6000b7fa3.rlib,libmore_asserts-b0363e1820129a83.rlib,libtarget_lexicon-475086f6a8f24210.rlib,libenumset-a8dab2289368dc2e.rlib,libsha2-5dd2404a8c554922.rlib,libdigest-81bf3c7960b8322d.rlib,libsubtle-58aa8fb0294818f3.rlib,libblock_buffer-36585f6641f448e8.rlib,libcrypto_common-c98f94ae0c4c78a5.rlib,libgeneric_array-6e4ac232c29896fa.rlib,libtypenum-ebe9c27ae5e39532.rlib,libenum_iterator-52e850472feeacd5.rlib,librkyv-9f5c6f36ab27c3a8.rlib,librend-b96908530510cb70.rlib,libmunge-d8a79c007eaac2aa.rlib,libbytecheck-c59b0329a482ecd8.rlib,libsimdutf8-ebff37ede628b903.rlib,librancor-094d44b18f3145d3.rlib,libptr_meta-136aa38454f4251a.rlib,libthiserror-4f07ded14f62d307.rlib,libjsonc_parser-74b5dd4b50c53438.rlib,libtext_size-832aa3a00e72e23e.rlib,libdissimilar-38264e8779661f7b.rlib,libtower_lsp-ea61414df3e3d78a.rlib,libhttparse-9bfe3f27eb358628.rlib,libdashmap-331ca706330fdeee.rlib,libhashbrown-d2680cee159d0b5f.rlib,libahash-df884279e7153405.rlib,libzerocopy-e92b15fc008ad999.rlib,libtower-6fa74cef377c93c5.rlib,libpin_project-23437e9213e8ae51.rlib,libtower_service-2ac9f4ae97c58352.rlib,libtower_layer-b9fc123164176eaf.rlib,libtracing-e76eeaace998fab2.rlib,libtracing_core-088accb4c16ac437.rlib,liblsp_types-d791515e51ad1d1b.rlib,libbitflags-088f2e89c54fdb9d.rlib,libcrossterm-237d6d131cf73b79.rlib,libsignal_hook_mio-949795d09abd767c.rlib,libsignal_hook-93752511cc5eafe9.rlib,libsignal_hook_registry-afa2f62c4bfc8fd4.rlib,libmio-f8f1cfde01d56c5d.rlib,liblog-2cd50a9ca0e785a5.rlib,liburl-40b1cd99f3668b0b.rlib,libidna-8dfd49e736b68caa.rlib,libidna_adapter-2ac9355e267fcb8c.rlib,libicu_normalizer-a43e536e71a33c0a.rlib,libicu_normalizer_data-ea255f4c70889627.rlib,libwrite16-de554543f01d274d.rlib,libutf8_iter-c9a0542e501a2830.rlib,libutf16_iter-bec1c3fbc050ecb4.rlib,libicu_properties-3ea6bb9fde107a3b.rlib,libicu_properties_data-46e47ab834320343.rlib,libicu_locid_transform-5e69b6f422d6a20e.rlib,libicu_locid_transform_data-a497626f6091b469.rlib,libicu_collections-302018483915dd47.rlib,libicu_provider-4ac35020fe57d489.rlib,libicu_locid-c49f67a6397e8957.rlib,liblitemap-6f8bcac4304badd9.rlib,libtinystr-243ba556c8c095e5.rlib,libzerovec-f08fcbb010a2fc6c.rlib,libwriteable-460d863c803d8bcc.rlib,libyoke-411179c3df40de6f.rlib,libzerofrom-531320b74f0156bf.rlib,libstable_deref_trait-7a0c28fa2978a376.rlib,libform_urlencoded-9cf7e3f07b49fc04.rlib,libpercent_encoding-5347e26963e51485.rlib,libthiserror-5bd7d07b7fb3961c.rlib,libclap-f970366ad4653ec6.rlib,libclap_builder-dbdbd927ce721f8d.rlib,libstrsim-bfeb46e99f5095b6.rlib,libanstream-be62b44d5fa238ef.rlib,libanstyle_query-81944356e2a146ec.rlib,libis_terminal_polyfill-d66113d124cbcd8a.rlib,libcolorchoice-a42d467debc710be.rlib,libanstyle_parse-f1fc9a8fe0c03a23.rlib,libutf8parse-20ddd8f49e586017.rlib,libclap_lex-d88cdd2d88439bd3.rlib,libanstyle-9ab1daa2e1fbdfa0.rlib,libsysinfo-403eadd5db6c810f.rlib,libobjc2_io_kit-9f2467d66caa66c8.rlib,libobjc2_core_foundation-bc8ab2ef561515d8.rlib,libbitflags-b438f7d2e099f112.rlib,libparking_lot-ce111dac586aa0ca.rlib,libparking_lot_core-b79a4442da7676f5.rlib,libcfg_if-d73b930b235d1f89.rlib,libsmallvec-7f2609e826ae5f0f.rlib,liblock_api-e915010f68a7b7a4.rlib,libscopeguard-1a3e3b060b04df67.rlib,libonce_cell-afb89dffa89626b8.rlib,libdprint_core-ade0922593944019.rlib,libserde_json-d4a8303189eef2fa.rlib,libitoa-1f68c8bb5066f655.rlib,libryu-21953a5e78420dd6.rlib,libbumpalo-18d1be689c987a36.rlib,librustc_hash-764232627b2feffb.rlib,libunicode_width-f92f3e19a34cbdf2.rlib,libcrossbeam_channel-71513e0a01806627.rlib,libcrossbeam_utils-988e919f473d30e1.rlib,libfutures-11844829c22a3ac1.rlib,libfutures_executor-a50ede566e2f7432.rlib,libfutures_util-9f4ff331c0ac9929.rlib,libmemchr-f74330283b63cbbb.rlib,libfutures_io-cabc3e2cb4d962fa.rlib,libslab-57933af5f5bd5586.rlib,libfutures_channel-9677b3d63e9970d4.rlib,libfutures_task-2fdc226b435ce740.rlib,libpin_utils-60b554e4a5492a3a.rlib,libtokio_util-7d97a0c897445e4b.rlib,libbytes-06cedae1ed0cb717.rlib,libfutures_core-bc705e5bbb0600cb.rlib,libfutures_sink-857e4b06d985e2ee.rlib,libtokio-a62614262cb7242d.rlib,libnum_cpus-b0dc183e9496406b.rlib,liblibc-98cc1dc09de89494.rlib,libpin_project_lite-6d3fc2b057748e16.rlib,libindexmap-07f23d54028f41ad.rlib,libhashbrown-a4a70d28ee1d19bd.rlib,libfoldhash-dc82ffd5da4807d4.rlib,libequivalent-e2a0d3ca43102c29.rlib,liballocator_api2-5230b8805d6ded41.rlib,libserde-d5b92ceb472abbb1.rlib,libanyhow-68753b7f955cef72.rlib}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,libcfg_if-*,liblibc-*,liballoc-*,librustc_std_workspace_core-*,libcore-*,libcompiler_builtins-*}.rlib" "-framework" "Security" "-framework" "CoreFoundation" "-framework" "IOKit" "-framework" "CoreFoundation" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.3.0" "-L" "/private/tmp/nix-build-dprint-0.50.1.drv-0/source/target/aarch64-apple-darwin/release/build/ring-0b37019cab507a3c/out" "-L" "/private/tmp/nix-build-dprint-0.50.1.drv-0/source/target/aarch64-apple-darwin/release/build/bzip2-sys-8a5ddd5b6b31d54d/out/lib" "-L" "/private/tmp/nix-build-dprint-0.50.1.drv-0/source/target/aarch64-apple-darwin/release/build/lzma-sys-5f1453a14f07dfd5/out" "-L" "/private/tmp/nix-build-dprint-0.50.1.drv-0/source/target/aarch64-apple-darwin/release/build/zstd-sys-52841e578e8d0575/out" "-o" "/private/tmp/nix-build-dprint-0.50.1.drv-0/source/target/aarch64-apple-darwin/release/deps/dprint-809126c5bac0f0b2" "-Wl,-dead_strip" "-nodefaultlibs" "/private/tmp/nix-build-dprint-0.50.1.drv-0/source/target/aarch64-apple-darwin/release/deps/dprint_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Undefined symbols for architecture arm64:
            "___unw_add_dynamic_eh_frame_section", referenced from:
                wasmer_compiler::engine::unwind::systemv::UnwindRegistry::publish::hf04abf430694aef8 in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.09.rcgu.o)
            "___unw_add_find_dynamic_unwind_sections", referenced from:
                wasmer_compiler::engine::unwind::systemv::UnwindRegistry::publish::hf04abf430694aef8 in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.09.rcgu.o)
            "___unw_remove_dynamic_eh_frame_section", referenced from:
                core::ptr::drop_in_place$LT$wasmer_compiler..engine..unwind..systemv..UnwindRegistry$GT$::h043595dafa21f167 in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.10.rcgu.o)
                core::ptr::drop_in_place$LT$wasmer_compiler..engine..unwind..systemv..UnwindRegistry$GT$::h043595dafa21f167 (.llvm.3748066778467563207) in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.03.rcgu.o)
                core::ptr::drop_in_place$LT$wasmer_compiler..engine..unwind..systemv..UnwindRegistry$GT$::h043595dafa21f167 (.llvm.14666711368173546885) in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.04.rcgu.o)
            "___unw_remove_find_dynamic_unwind_sections", referenced from:
                core::ptr::drop_in_place$LT$wasmer_compiler..engine..unwind..systemv..UnwindRegistry$GT$::h043595dafa21f167 in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.10.rcgu.o)
                core::ptr::drop_in_place$LT$wasmer_compiler..engine..unwind..systemv..UnwindRegistry$GT$::h043595dafa21f167 (.llvm.3748066778467563207) in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.03.rcgu.o)
                core::ptr::drop_in_place$LT$wasmer_compiler..engine..unwind..systemv..UnwindRegistry$GT$::h043595dafa21f167 (.llvm.14666711368173546885) in libwasmer_compiler-3a345d16ab2081dc.rlib(wasmer_compiler-3a345d16ab2081dc.wasmer_compiler.b6b30d8164d7eee4-cgu.04.rcgu.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `dprint` (bin "dprint") due to 1 previous error</pre>
