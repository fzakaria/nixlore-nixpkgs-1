From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 07 Jul 2025 06:03:46 +0000
Message-ID: <262427.c3043581063@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3043581063
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 262427`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/16108732606

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- homebridge
- homebridge-config-ui-x

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- homebridge
- homebridge-config-ui-x

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- homebridge-config-ui-x

  :white_check_mark: 1 package built:

- homebridge

---

Error logs: `x86_64-darwin`

homebridge-config-ui-x
<pre>npm error In file included from /nix/store/6wqyvqp3dnch8jj3pvcsx8smssll67gs-nodejs-22.16.0-source/deps/v8/include/v8-array-buffer.h:13:
npm error In file included from /nix/store/6wqyvqp3dnch8jj3pvcsx8smssll67gs-nodejs-22.16.0-source/deps/v8/include/v8-object.h:10:
npm error /nix/store/6wqyvqp3dnch8jj3pvcsx8smssll67gs-nodejs-22.16.0-source/deps/v8/include/v8-persistent-handle.h:512:26: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (*)(const WeakCallbackInfo<void> &)') converts to incompatible function type [-Wcast-function-type-mismatch]
npm error   512 |                          reinterpret_cast<Callback>(callback), type);
npm error       |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error ../../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
npm error       |                                                  ^
npm error 5 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/swzij8xmzv1c81rvhcf2fzlnarjpjcnb-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Darwin 22.6.0
npm error gyp ERR! command "/nix/store/swzij8xmzv1c81rvhcf2fzlnarjpjcnb-nodejs-22.16.0/bin/node" "/nix/store/swzij8xmzv1c81rvhcf2fzlnarjpjcnb-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /nix/var/nix-build-homebridge-config-ui-x-4.76.0.drv-0/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
npm error gyp ERR! node -v v22.16.0
npm error gyp ERR! node-gyp -v v11.0.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/var/nix-build-homebridge-config-ui-x-4.76.0.drv-0/cache/_logs/2025-07-07T06_03_17_326Z-debug-0.log</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- homebridge-config-ui-x

  :white_check_mark: 1 package built:

- homebridge

---

Error logs: `aarch64-darwin`

homebridge-config-ui-x
<pre>npm error In file included from /nix/store/q916q90nma27qyqidsl949xf43r2jgkg-nodejs-22.16.0-source/deps/v8/include/v8-array-buffer.h:13:
npm error In file included from /nix/store/q916q90nma27qyqidsl949xf43r2jgkg-nodejs-22.16.0-source/deps/v8/include/v8-object.h:10:
npm error /nix/store/q916q90nma27qyqidsl949xf43r2jgkg-nodejs-22.16.0-source/deps/v8/include/v8-persistent-handle.h:512:26: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (*)(const WeakCallbackInfo<void> &)') converts to incompatible function type [-Wcast-function-type-mismatch]
npm error   512 |                          reinterpret_cast<Callback>(callback), type);
npm error       |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error ../../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
npm error       |                                                  ^
npm error 5 warnings and 1 error generated.
npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Darwin 23.6.0
npm error gyp ERR! command "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node" "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /nix/var/nix-build-homebridge-config-ui-x-4.76.0.drv-0/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
npm error gyp ERR! node -v v22.16.0
npm error gyp ERR! node-gyp -v v11.0.0
npm error gyp ERR! not ok
npm error A complete log of this run can be found in: /nix/var/nix-build-homebridge-config-ui-x-4.76.0.drv-0/cache/_logs/2025-07-07T05_56_56_456Z-debug-0.log</pre>
