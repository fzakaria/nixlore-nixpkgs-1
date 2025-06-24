From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] Firefox: 139.0.4 -> 140.0; 128.11.0esr -> 128.12.0esr
Date: Tue, 24 Jun 2025 12:16:33 +0000
Message-ID: <419526.c3000121263@nixpkgs.nixlore.dev>
In-Reply-To: <419526@nixpkgs.nixlore.dev>
References: <419526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419526#issuecomment-3000121263
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/ch0v9hf7b6s6ydaqp82xv67cr68i0g0r-wasm32-unknown-wasi-clang-wrapper-19.1.7/bin/wasm32-unknown-wasi-cc --sysroot=/nix/store/iy1whmv2y59d7bgdihiv3pvj7ap7hsgk-wasi-sysroot -o wasm2c_sandbox_wrapper.wasm -c -I/private/tmp/nix-build-firefox-unwrapped-140.0.drv-0/firefox-140.0/media/libsoundtouch/src -I/private/tmp/nix-build-firefox-unwrapped-140.0.drv-0/firefox-140.0/objdir/m>
/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash: line 1: /nix/store/ch0v9hf7b6s6ydaqp82xv67cr68i0g0r-wasm32-unknown-wasi-clang-wrapper-19.1.7/bin/wasm32-unknown-wasi-cc: No such file or directory
make[3]: *** [/private/tmp/nix-build-firefox-unwrapped-140.0.drv-0/firefox-140.0/config/rules.mk:592: wasm2c_sandbox_wrapper.wasm] Error 127
make[3]: Leaving directory '/private/tmp/nix-build-firefox-unwrapped-140.0.drv-0/firefox-140.0/objdir/media/libsoundtouch/src'
make[2]: *** [/private/tmp/nix-build-firefox-unwrapped-140.0.drv-0/firefox-140.0/config/recurse.mk:72: media/libsoundtouch/src/pre-compile] Error 2
make[2]: *** Waiting for unfinished jobs....
```

@booxter one more issue :melting_face:
