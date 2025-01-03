From: "AidanRB" <AidanRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: immich
Date: Fri, 03 Jan 2025 14:28:18 +0000
Message-ID: <370622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370622
X-GitHub-Login: AidanRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build services.immich.enable = true;

## Build log

Build Log
```
building Nix...
building the system configuration...
these 38 derivations will be built:
  /nix/store/bxp6g57limvwiga61vdlyvhy7i8rp6wd-postgresql-14.15.drv
  /nix/store/85b8xc0g9pkij2rnfpgc29mwrfsi89gh-pgvecto-rs-0.3.0.drv
  /nix/store/hd1lvmlw469p5b3710483q6dxny9ffsw-postgresql-and-plugins-14.15.drv
  /nix/store/js763npw5irhjrv7465ax2ajjdrk8i0i-system-path.drv
  /nix/store/j0zxpf2ak77aqw6ml15k8npsyagw3svb-dbus-1.drv
  /nix/store/7wg95144j85w7zyw9ga3q89ykz0fkahq-X-Restart-Triggers-dbus.drv
  /nix/store/36y1n5rghgrj7i2hfncpgf772xl95zy2-unit-dbus.service.drv
  /nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv
  /nix/store/m2bldvq70f5h3n81wpamaz48q285yj02-python3.12-triton-3.1.0.drv
  /nix/store/m1x499l7jimv7dmfk5xd7ycg52b119is-python3.12-torch-2.5.1.drv
  /nix/store/rky360bni0n7l96m0d3d1733a89qijx3-python3.12-torchvision-0.20.1.drv
  /nix/store/qjcm0qwd3g8gjffrnan11r15jl1yfpj4-python3.12-albumentations-1.4.23.drv
  /nix/store/h4m5gi36j7ki6sdvhjvzqd0558fyali0-python3.12-insightface-0.7.3.drv
  /nix/store/fkjfihv0rabvldxb8ihdyg8lsdgx44cj-immich-machine-learning-1.123.0.drv
  /nix/store/4qfjd21j408nrcclqbz371dsz75zsg5g-unit-immich-machine-learning.service.drv
  /nix/store/8gx3a46ck4f5rmyhrxg74n74mddzjx0m-X-Restart-Triggers-polkit.drv
  /nix/store/7sxfszlxr59q45wbdny2dv2j3vyfhrsc-unit-polkit.service.drv
  /nix/store/hx7qgnxwr8q7a7iyk8v2rq2bv0sk1125-unit-accounts-daemon.service.drv
  /nix/store/jhyrsvrslzr03xx8kxgpk4430s0h102k-unit-postgresql.service.drv
  /nix/store/ipczghvcbix8nf91hnl0khkr72djjr5s-immich-1.123.0.drv
  /nix/store/qnzqjkwl1lngl83pclqyidv5izc7fidv-unit-immich-server.service.drv
  /nix/store/0b0p7zcjad44a8pbgh135ypaw2zmx6ww-system-units.drv
  /nix/store/h6lf8hin1iz51x6ab55nvdzab5d7yg57-system-crontab.drv
  /nix/store/1290wpih8msc62lf99hwjrrqbs422qrf-crontabs.drv
  /nix/store/dhqqm7kdg9nsb1wj7fmbfq97hd442qlj-set-environment.drv
  /nix/store/2l7d5p1d5nkxzi22isaa6rqc4clh6vzm-etc-fish-nixos-env-preinit.fish.drv
  /nix/store/4amgc8f32qizjaa2babk54md6clf3a2b-postgresql-and-plugins-14.15_fish-completions.drv
  /nix/store/bcmv0p9wpfv9nigm3rwnqg61d4id4r8c-postgresql-configfile-check.drv
  /nix/store/l8hbk4rvwp28d1xxh65f551w75jbpr51-man-paths.drv
  /nix/store/sal8xa8k0cscdhmk37ncm38jcyzawrnl-man-cache.drv
  /nix/store/b40bhnkhc57hlf9md56frlaln2m33vw6-etc-man_db.conf.drv
  /nix/store/d884vxnbkdk521h55pc556pm3zpkkwj1-etc-pam-environment.drv
  /nix/store/i07i58lqzhlabvjd7v4hm17hs9229280-system_fish-completions.drv
  /nix/store/mhmn31p78avyxkym0qhhi3fv7m4ww7ng-etc-profile.drv
  /nix/store/pqcanyyckb34lw6jx1lj2qk3lscgih1b-unit-dbus.service.drv
  /nix/store/s3pz3510ccnwg3s37w7ps3b0lpj1mm5w-user-units.drv
  /nix/store/xiv0f1nhb4fnnhlb465hclacg1zrcrjb-etc.drv
  /nix/store/4d1w0gk3g0kip6w3g7z35y7xbkdy4a6z-nixos-system-base-25.05beta729683.88195a94f390.drv
building '/nix/store/ipczghvcbix8nf91hnl0khkr72djjr5s-immich-1.123.0.drv'...
building '/nix/store/bxp6g57limvwiga61vdlyvhy7i8rp6wd-postgresql-14.15.drv'...
building '/nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/p2dhjk3i3b48lz6w87jkkl3829iqyb24-postgresql-14.15.tar.bz2
Running phase: unpackPhase
unpacking source archive /nix/store/vj3r8lf1f3nfrb2bp08nn7yymzchxb5d-source/server
source root is server
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/server/package-lock.json and /nix/store/wqrakixsc4axf3k56w0fnshf2nig38cr-immich-1.123.0-npm-deps/package-lock.json
Making cache writable
Running phase: unpackPhase
unpacking source archive /nix/store/j1n7qq82h37j6gdsq3jjpz4jn0gc1p0i-source
\\Installing dependencies
```
--- truncated for length, I can provide the entire log in a pastebin if necessary ---
```
-- Performing Test CXX_SUPPORTS_PESSIMIZING_MOVE_FLAG - Success
-- Performing Test CXX_SUPPORTS_NOEXCEPT_TYPE_FLAG
checking for explicit_bzero... yes
-- Performing Test CXX_SUPPORTS_NOEXCEPT_TYPE_FLAG - Success
-- Performing Test CXX_WONT_WARN_ON_FINAL_NONVIRTUALDTOR
checking for fls... no
-- Performing Test CXX_WONT_WARN_ON_FINAL_NONVIRTUALDTOR - Failed
-- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG
checking for getopt... yes
npm error code 1
npm error path /build/server/node_modules/cpu-features
npm error command failed
npm error command sh -c node buildcheck.js > buildcheck.gypi && node-gyp rebuild
npm error make: Entering directory '/build/server/node_modules/cpu-features/build'
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_aarch64_linux_or_android.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_aarch64_macos_or_iphone.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_arm_linux_or_android.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_mips_linux_or_android.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_ppc_linux.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_freebsd.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_linux_or_android.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_macos.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_windows.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/filesystem.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/stack_line_reader.o
npm error   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/string_view.o
npm error rm -f Release/obj.target/deps/cpu_features/cpu_features.a Release/obj.target/deps/cpu_features/cpu_features.a.ar-file-list; mkdir -p `dirname Release/obj.target/deps/cpu_features/cpu_features.a`
npm error ar crs Release/obj.target/deps/cpu_features/cpu_features.a @Release/obj.target/deps/cpu_features/cpu_features.a.ar-file-list
npm error   COPY Release/cpu_features.a
npm error   CXX(target) Release/obj.target/cpufeatures/src/binding.o
npm error make: Leaving directory '/build/server/node_modules/cpu-features/build'
npm error gyp info it worked if it ends with ok
npm error gyp info using node-gyp@10.2.0
npm error gyp info using node@22.11.0 | linux | x64
npm error gyp info find Python using Python version 3.12.8 found at "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3"
npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/include/node/config.gypi'
npm error gyp info spawn /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3
npm error gyp info spawn args [
npm error gyp info spawn args '/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
npm error gyp info spawn args 'binding.gyp',
npm error gyp info spawn args '-f',
npm error gyp info spawn args 'make',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/build/server/node_modules/cpu-features/build/config.gypi',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/common.gypi',
npm error gyp info spawn args '-Dlibrary=shared_library',
npm error gyp info spawn args '-Dvisibility=default',
npm error gyp info spawn args '-Dnode_root_dir=/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source',
npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp',
npm error gyp info spawn args '-Dnode_lib_file=/nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/$(Configuration)/node.lib',
npm error gyp info spawn args '-Dmodule_root_dir=/build/server/node_modules/cpu-features',
npm error gyp info spawn args '-Dnode_engine=v8',
npm error gyp info spawn args '--depth=.',
npm error gyp info spawn args '--no-parallel',
npm error gyp info spawn args '--generator-output',
npm error gyp info spawn args 'build',
npm error gyp info spawn args '-Goutput_dir=.'
npm error gyp info spawn args ]
npm error gyp info spawn make
npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm error In file included from ../src/binding.cc:3:
npm error ../../nan/nan.h: In function 'void Nan::SetAccessor(v8::Local<v8::ObjectTemplate>, v8::Local<v8::String>, GetterCallback, SetterCallback, v8::Local<v8::Value>, v8::AccessControl, v8::PropertyAttribute, imp::Sig)':
npm error ../../nan/nan.h:2548:19: error: no matching function for call to 'v8::ObjectTemplate::SetAccessor(v8::Local<v8::String>&, void (*&)(v8::Local<v8::Name>, const v8::PropertyCallbackInfo<v8::Value>&), void (*&)(v8::Local<v8::Name>, v8::Local<v8::Value>, const v8::PropertyCallbackInfo<void>&), v8::Local<v8::Object>&, v8::AccessControl&, v8::PropertyAttribute&)'
npm error  2548 |   tpl->SetAccessor(
npm error       |   ~~~~~~~~~~~~~~~~^
npm error  2549 |       name
npm error       |       ~~~~         
npm error  2550 |     , getter_
npm error       |     ~~~~~~~~~      
npm error  2551 |     , setter_
npm error       |     ~~~~~~~~~      
npm error  2552 |     , obj
npm error       |     ~~~~~          
npm error  2553 |     , settings
npm error       |     ~~~~~~~~~~     
npm error  2554 |     , attribute
npm error       |     ~~~~~~~~~~~    
npm error  2555 | #if (NODE_MODULE_VERSION < NODE_16_0_MODULE_VERSION)
npm error       | ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error  2556 |     , signature
npm error       |     ~~~~~~~~~~~    
npm error  2557 | #endif
npm error       | ~~~~~~             
npm error  2558 |   );
npm error       |   ~                
npm error In file included from /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-function.h:15,
npm error                  from /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8.h:33,
npm error                  from /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/src/node.h:73,
npm error                  from ../src/binding.cc:1:
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1049:8: note: candidate: 'void v8::ObjectTemplate::SetAccessor(v8::Local<v8::String>, v8::AccessorGetterCallback, v8::AccessorSetterCallback, v8::Local<v8::Value>, v8::PropertyAttribute, v8::SideEffectType, v8::SideEffectType)'
npm error  1049 |   void SetAccessor(
npm error       |        ^~~~~~~~~~~
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1052:61: note:   no known conversion for argument 5 from 'v8::AccessControl' to 'v8::PropertyAttribute'
npm error  1052 |       Local<Value> data = Local<Value>(), PropertyAttribute attribute = None,
npm error       |                                           ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1055:8: note: candidate: 'void v8::ObjectTemplate::SetAccessor(v8::Local<v8::Name>, v8::AccessorNameGetterCallback, v8::AccessorNameSetterCallback, v8::Local<v8::Value>, v8::PropertyAttribute, v8::SideEffectType, v8::SideEffectType)'
npm error  1055 |   void SetAccessor(
npm error       |        ^~~~~~~~~~~
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1058:61: note:   no known conversion for argument 5 from 'v8::AccessControl' to 'v8::PropertyAttribute'
npm error  1058 |       Local<Value> data = Local<Value>(), PropertyAttribute attribute = None,
npm error       |                                           ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
npm error ../../nan/nan.h: In function 'void Nan::SetAccessor(v8::Local<v8::ObjectTemplate>, v8::Local<v8::String>, GetterCallback, SetterCallback, v8::Local<v8::Value>, v8::AccessControl, v8::PropertyAttribute)':
npm error ../../nan/nan.h:2594:19: error: no matching function for call to 'v8::ObjectTemplate::SetAccessor(v8::Local<v8::String>&, void (*&)(v8::Local<v8::Name>, const v8::PropertyCallbackInfo<v8::Value>&), void (*&)(v8::Local<v8::Name>, v8::Local<v8::Value>, const v8::PropertyCallbackInfo<void>&), v8::Local<v8::Object>&, v8::AccessControl&, v8::PropertyAttribute&)'
npm error  2594 |   tpl->SetAccessor(
npm error       |   ~~~~~~~~~~~~~~~~^
npm error  2595 |       name
npm error       |       ~~~~         
npm error  2596 |     , getter_
npm error       |     ~~~~~~~~~      
npm error  2597 |     , setter_
npm error       |     ~~~~~~~~~      
npm error  2598 |     , obj
npm error       |     ~~~~~          
npm error  2599 |     , settings
npm error       |     ~~~~~~~~~~     
npm error  2600 |     , attribute
npm error       |     ~~~~~~~~~~~    
npm error  2601 |   );
npm error       |   ~                
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1049:8: note: candidate: 'void v8::ObjectTemplate::SetAccessor(v8::Local<v8::String>, v8::AccessorGetterCallback, v8::AccessorSetterCallback, v8::Local<v8::Value>, v8::PropertyAttribute, v8::SideEffectType, v8::SideEffectType)'
npm error  1049 |   void SetAccessor(
npm error       |        ^~~~~~~~~~~
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1052:61: note:   no known conversion for argument 5 from 'v8::AccessControl' to 'v8::PropertyAttribute'
npm error  1052 |       Local<Value> data = Local<Value>(), PropertyAttribute attribute = None,
npm error       |                                           ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1055:8: note: candidate: 'void v8::ObjectTemplate::SetAccessor(v8::Local<v8::Name>, v8::AccessorNameGetterCallback, v8::AccessorNameSetterCallback, v8::Local<v8::Value>, v8::PropertyAttribute, v8::SideEffectType, v8::SideEffectType)'
npm error  1055 |   void SetAccessor(
npm error       |        ^~~~~~~~~~~
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1058:61: note:   no known conversion for argument 5 from 'v8::AccessControl' to 'v8::PropertyAttribute'
npm error  1058 |       Local<Value> data = Local<Value>(), PropertyAttribute attribute = None,
npm error       |                                           ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
npm error ../src/binding.cc: At global scope:
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/src/node.h:1232:7: warning: cast between incompatible function types from 'void (*)(Nan::ADDON_REGISTER_FUNCTION_ARGS_TYPE)' {aka 'void (*)(v8::Local<v8::Object>)'} to 'node::addon_register_func' {aka 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, void*)'} [-Wcast-function-type]
npm error  1232 |       (node::addon_register_func) (regfunc),                          \
npm error       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/src/node.h:1266:3: note: in expansion of macro 'NODE_MODULE_X'
npm error  1266 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
npm error       |   ^~~~~~~~~~~~~
npm error ../src/binding.cc:151:1: note: in expansion of macro 'NODE_MODULE'
npm error   151 | NODE_MODULE(cpufeatures, init)
npm error       | ^~~~~~~~~~~
npm error make: *** [cpufeatures.target.mk:117: Release/obj.target/cpufeatures/src/binding.o] Error 1
npm error gyp ERR! build error 
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Linux 6.6.66
npm error gyp ERR! command "/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/bin/node" "/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /build/server/node_modules/cpu-features
npm error gyp ERR! node -v v22.11.0
npm error gyp ERR! node-gyp -v v10.2.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /build/cache/_logs/2025-01-03T14_21_51_971Z-debug-0.log
error: builder for '/nix/store/ipczghvcbix8nf91hnl0khkr72djjr5s-immich-1.123.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/qnzqjkwl1lngl83pclqyidv5izc7fidv-unit-immich-server.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0b0p7zcjad44a8pbgh135ypaw2zmx6ww-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xiv0f1nhb4fnnhlb465hclacg1zrcrjb-etc.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-postgresql-14.15.drv-9/build/postgresql-14.15"': Directory not empty
error: 1 dependencies of derivation '/nix/store/4d1w0gk3g0kip6w3g7z35y7xbkdy4a6z-nixos-system-base-25.05beta729683.88195a94f390.drv' failed to build
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05beta724962.d70bd19e0a38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@jvanbruegge

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370622
