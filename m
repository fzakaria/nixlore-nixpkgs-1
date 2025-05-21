From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tree-sitter v0.25.3 (with `webUISupport` enabled)
Date: Wed, 21 May 2025 18:44:33 +0000
Message-ID: <409511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409511
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```nix
          (tree-sitter.override {
            webUISupport = true;
          })
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k34x8bf4pja34b1v9gkr5a7bpy4ki9iy-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/Cargo.lock and /private/tmp/nix-build-tree-sitter-0.25.3.drv-0/tree-sitter-0.25.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
[1m[32m   Compiling[0m proc-macro2 v1.0.93
[1m[32m   Compiling[0m unicode-ident v1.0.15
[1m[32m   Compiling[0m libc v0.2.169
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m stable_deref_trait v1.2.0
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m pkg-config v0.3.31
[1m[32m   Compiling[0m vcpkg v0.2.15
[1m[32m   Compiling[0m writeable v0.5.5
[1m[32m   Compiling[0m serde v1.0.217
[1m[32m   Compiling[0m litemap v0.7.4
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m log v0.4.25
[1m[32m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[32m   Compiling[0m icu_properties_data v1.5.0
[1m[32m   Compiling[0m smallvec v1.13.2
[1m[32m   Compiling[0m glob v0.3.2
[1m[32m   Compiling[0m utf16_iter v1.0.5
[1m[32m   Compiling[0m equivalent v1.0.1
[1m[32m   Compiling[0m rustls-pki-types v1.10.1
[1m[32m   Compiling[0m hashbrown v0.15.2
[1m[32m   Compiling[0m icu_normalizer_data v1.5.0
[1m[32m   Compiling[0m utf8_iter v1.0.4
[1m[32m   Compiling[0m write16 v1.0.0
[1m[32m   Compiling[0m percent-encoding v2.3.1
[1m[32m   Compiling[0m utf8parse v0.2.2
[1m[32m   Compiling[0m spin v0.9.8
[1m[32m   Compiling[0m prettyplease v0.2.29
[1m[32m   Compiling[0m bitflags v2.8.0
[1m[32m   Compiling[0m httparse v1.9.5
[1m[32m   Compiling[0m itoa v1.0.14
[1m[32m   Compiling[0m untrusted v0.9.0
[1m[32m   Compiling[0m clang-sys v1.8.1
[1m[32m   Compiling[0m anstyle-parse v0.2.6
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m rustls v0.23.21
[1m[32m   Compiling[0m serde_json v1.0.137
[1m[32m   Compiling[0m same-file v1.0.6
[1m[32m   Compiling[0m indexmap v2.7.1
[1m[32m   Compiling[0m regex-syntax v0.8.5
[1m[32m   Compiling[0m fnv v1.0.7
[1m[32m   Compiling[0m anstyle v1.0.10
[1m[32m   Compiling[0m anstyle-query v1.1.2
[1m[32m   Compiling[0m adler2 v2.0.0
[1m[32m   Compiling[0m bytes v1.9.0
[1m[32m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[32m   Compiling[0m minimal-lexical v0.2.1
[1m[32m   Compiling[0m colorchoice v1.0.3
[1m[32m   Compiling[0m miniz_oxide v0.8.3
[1m[32m   Compiling[0m anstream v0.6.18
[1m[32m   Compiling[0m nom v7.1.3
[1m[32m   Compiling[0m quote v1.0.38
[1m[32m   Compiling[0m http v1.2.0
[1m[32m   Compiling[0m syn v2.0.96
[1m[32m   Compiling[0m walkdir v2.5.0
[1m[32m   Compiling[0m jobserver v0.1.32
[1m[32m   Compiling[0m getrandom v0.2.15
[1m[32m   Compiling[0m fsevent-sys v4.1.0
[1m[32m   Compiling[0m filetime v0.2.25
[1m[32m   Compiling[0m cc v1.2.10
[1m[32m   Compiling[0m form_urlencoded v1.2.1
[1m[32m   Compiling[0m libloading v0.8.6
[1m[32m   Compiling[0m crc32fast v1.4.2
[1m[32m   Compiling[0m anyhow v1.0.95
[1m[32m   Compiling[0m zeroize v1.8.1
[1m[32m   Compiling[0m subtle v2.6.1
[1m[32m   Compiling[0m clap_lex v0.7.4
[1m[32m   Compiling[0m bindgen v0.71.1
[1m[32m   Compiling[0m strsim v0.11.1
[1m[32m   Compiling[0m semver v1.0.25
[1m[32m   Compiling[0m notify-types v2.0.0
[1m[32m   Compiling[0m either v1.13.0
[1m[32m   Compiling[0m regex-automata v0.4.9
[1m[32m   Compiling[0m heck v0.5.0
[1m[32m   Compiling[0m ryu v1.0.18
[1m[32m   Compiling[0m once_cell v1.20.2
[1m[32m   Compiling[0m winnow v0.6.24
[1m[32m   Compiling[0m base64 v0.22.1
[1m[32m   Compiling[0m cexpr v0.6.0
[1m[32m   Compiling[0m itertools v0.13.0
[1m[32m   Compiling[0m ureq-proto v0.2.4
[1m[32m   Compiling[0m notify v8.0.0
[1m[32m   Compiling[0m clap_builder v4.5.27
[1m[32m   Compiling[0m openssl-sys v0.9.104
[1m[32m   Compiling[0m libz-sys v1.1.21
[1m[32m   Compiling[0m ring v0.17.8
[1m[32m   Compiling[0m libssh2-sys v0.3.0
[1m[32m   Compiling[0m libgit2-sys v0.18.0+1.9.0
[1m[32m   Compiling[0m flate2 v1.0.35
[1m[32m   Compiling[0m rustls-pemfile v2.2.0
[1m[32m   Compiling[0m regex v1.11.1
[1m[32m   Compiling[0m webpki-roots v0.26.7
[1m[32m   Compiling[0m utf-8 v0.7.6
[1m[32m   Compiling[0m synstructure v0.13.1
[1m[32m   Compiling[0m file-id v0.2.2
[1m[32m   Compiling[0m rustc-hash v2.1.0
[1m[32m   Compiling[0m notify-debouncer-full v0.5.0
[1m[32m   Compiling[0m indoc v2.0.5
[1m[32m   Compiling[0m zerofrom-derive v0.1.5
[1m[32m   Compiling[0m yoke-derive v0.7.5
[1m[32m   Compiling[0m zerovec-derive v0.10.3
[1m[32m   Compiling[0m displaydoc v0.2.5
[1m[32m   Compiling[0m icu_provider_macros v1.5.0
[1m[32m   Compiling[0m serde_derive v1.0.217
[1m[32m   Compiling[0m clap_derive v4.5.24
[1m[32m   Compiling[0m zerofrom v0.1.5
[1m[32m   Compiling[0m yoke v0.7.5
[1m[32m   Compiling[0m zerovec v0.10.4
[1m[32m   Compiling[0m tinystr v0.7.6
[1m[32m   Compiling[0m icu_collections v1.5.0
[1m[32m   Compiling[0m clap v4.5.27
[1m[32m   Compiling[0m icu_locid v1.5.0
[1m[32m   Compiling[0m rustls-webpki v0.102.8
[1m[32m   Compiling[0m icu_provider v1.5.0
[1m[32m   Compiling[0m icu_locid_transform v1.5.0
[1m[32m   Compiling[0m icu_properties v1.5.1
[1m[32m   Compiling[0m toml_datetime v0.6.8
[1m[32m   Compiling[0m serde_spanned v0.6.8
[1m[32m   Compiling[0m toml_edit v0.22.22
[1m[32m   Compiling[0m icu_normalizer v1.5.0
[1m[32m   Compiling[0m idna_adapter v1.2.0
[1m[32m   Compiling[0m idna v1.0.3
[1m[32m   Compiling[0m ureq v3.0.0
[1m[32m   Compiling[0m url v2.5.4
[1m[32m   Compiling[0m toml v0.8.19
[1m[32m   Compiling[0m git2 v0.20.0
[1m[32m   Compiling[0m xtask v0.1.0 (/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/xtask)
[1m[32m    Finished[0m `dev` profile [unoptimized + debuginfo] target(s) in 19.38s
[1m[32m     Running[0m `target/debug/xtask build-wasm --debug`
cache:INFO: [32mgenerating system headers: sysroot_install.stamp... (this will be cached in "/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot_install.stamp" for subsequent builds)[0m
Traceback (most recent call last):
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/emcc.py", line 1597, in <module>
    sys.exit(main(sys.argv))
             ^^^^^^^^^^^^^^
  File "/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib/python3.12/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/emcc.py", line 1590, in main
    ret = run(args)
          ^^^^^^^^^
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/emcc.py", line 670, in run
    linker_args = phase_compile_inputs(options, state, newargs)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib/python3.12/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/emcc.py", line 919, in phase_compile_inputs
    system_libs.ensure_sysroot()
  File "/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib/python3.12/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/tools/system_libs.py", line 2519, in ensure_sysroot
    cache.get('sysroot_install.stamp', install_system_headers, what='system headers')
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/tools/cache.py", line 179, in get
    creator(str(cachename))
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/tools/system_libs.py", line 2486, in install_system_headers
    copytree_exist_ok(src, dest)
  File "/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/tools/system_libs.py", line 2463, in copytree_exist_ok
    shutil.copytree(src, dst, dirs_exist_ok=True)
  File "/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib/python3.12/shutil.py", line 600, in copytree
    return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib/python3.12/shutil.py", line 554, in _copytree
    raise Error(errors)
shutil.Error: [('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/GLES3/gl2ext.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/GLES3/gl2ext.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/GLES3/gl2ext.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/GLES3/gl3.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/GLES3/gl3.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/GLES3/gl3.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_clipboard.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_clipboard.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_clipboard.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_haptic.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_haptic.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_haptic.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_endian.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_endian.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_endian.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_error.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_error.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_error.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_types.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_types.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_types.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_keycode.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_keycode.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_keycode.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_keyboard.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_keyboard.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_keyboard.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_gfxPrimitives.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_gfxPrimitives.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_gfxPrimitives.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_main.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_main.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_main.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_stdinc.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_stdinc.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_stdinc.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_scancode.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_scancode.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_scancode.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_quit.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_quit.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_quit.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_touch.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_touch.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_touch.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_opengles2.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_opengles2.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_opengles2.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_ttf.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_ttf.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_ttf.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_name.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_name.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_name.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_platform.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_platform.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_platform.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_shape.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_shape.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_shape.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_loadso.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_loadso.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_loadso.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_config.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_config.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_config.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_audio.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_audio.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_audio.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_opengl.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_opengl.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_opengl.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_blendmode.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_blendmode.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_blendmode.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_gesture.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_gesture.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_gesture.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_rotozoom.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_rotozoom.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_rotozoom.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_opengles.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_opengles.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_opengles.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_hints.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_hints.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_hints.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_mouse.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_mouse.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_mouse.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_mixer.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_mixer.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_mixer.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_timer.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_timer.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_timer.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_surface.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_surface.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_surface.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_atomic.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_atomic.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_atomic.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_log.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_log.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_log.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_rwops.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_rwops.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_rwops.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_render.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_render.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_render.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_syswm.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_syswm.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_syswm.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_video.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_video.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_video.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_assert.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_assert.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_assert.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_version.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_version.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_version.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_copying.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_copying.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_copying.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_thread.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_thread.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_thread.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_rect.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_rect.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_rect.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_mutex.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_mutex.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_mutex.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_joystick.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_joystick.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_joystick.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_compat.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_compat.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_compat.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_pixels.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_pixels.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_pixels.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_image.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_image.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_image.h'"), ('/nix/store/bzq9l9651iqfk63glxdd3z7lxl10lilz-emscripten-4.0.8/share/emscripten/system/include/fakesdl/SDL_cpuinfo.h', '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_cpuinfo.h', "[Errno 13] Permission denied: '/private/tmp/nix-build-tree-sitter-0.25.3.drv-0/source/.emscriptencache/sysroot/include/fakesdl/SDL_cpuinfo.h'")]
Failed to compile the Tree-sitter WASM library:
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/vxjjj269zf76pw6vxwkqd63m6xr927cn-source`

### Notify maintainers

@Profpatsch

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409511
