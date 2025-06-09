From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnBerryDeps: "bad certificate format" error on macOS
Date: Mon, 09 Jun 2025 14:58:36 +0000
Message-ID: <415328.c2956053303@nixpkgs.nixlore.dev>
In-Reply-To: <415328@nixpkgs.nixlore.dev>
References: <415328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415328#issuecomment-2956053303
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Maybe you can test if it worked previously?

9 Jun 2025 16:56:25 Fugi ***@***.***>:

> 
>      [Image]*fugidev* created an issue (NixOS/nixpkgs#415328)[https://github.com/NixOS/nixpkgs/issues/415328]
>     
> 
> *Nixpkgs version*
> 
> * Unstable (25.11)
> 
> *Describe the bug*
> 
> fetchYarnBerryDeps fails to fetch any url on macOS with the error "bad certificate format".
> 
> 
> *Steps to reproduce*
> 
> Checkout nixpkgs master and try for example one of:
> 
> * *nix build .#ytmdesktop.yarnOfflineCache --rebuild*
> * *nix-build -A ytmdesktop.yarnOfflineCache --check*
> 
> *Expected behaviour*
> 
> It should fetch the dependencies, like it does on linux.
> 
> 
> *Screenshots*
> 
> /No response/
> 
> 
> *Relevant log output*
> 
> checking outputs of '/nix/store/f851m06if01pb9z9amib9ql2i9c149yc-offline.drv'...
> Running phase: unpackPhase
> unpacking source archive /nix/store/p58v7anjhhmx3z28g3ia4diwj6f786xd-source
> source root is source
> Running phase: patchPhase
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> no configure script, doing nothing
> Running phase: buildPhase
> CacheKey { version: 10, compression: Some(0) }
> Fetching https://registry.npmjs.org/array.prototype.flatmap/-/array.prototype.flatmap-1.3.2.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/accepts/-/accepts-1.3.8.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/fastify-plugin/-/fastify-plugin-5.0.1.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/plugin-vue/-/plugin-vue-5.2.1.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/espree/-/espree-9.6.1.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/parseargs/-/parseargs-0.11.0.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/tracer/-/tracer-7.6.1.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/ansi-regex/-/ansi-regex-5.0.1.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/move-file/-/move-file-2.0.1.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/environment/-/environment-1.1.0.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/plugin-request-log/-/plugin-request-log-1.0.4.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/path-key/-/path-key-3.1.1.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/cliui/-/cliui-8.0.2.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/runtime-core/-/runtime-core-3.5.13.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/ajv-compiler/-/ajv-compiler-4.0.1.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/cross-spawn-promise/-/cross-spawn-promise-2.0.0.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/global-agent/-/global-agent-3.0.0.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/word-wrap/-/word-wrap-1.2.6.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/bluebird/-/bluebird-3.7.2.tgz failed (try 1/5): bad certificate format
> Fetching ***@***.***/linux-riscv64/-/linux-riscv64-0.21.5.tgz failed (try 1/5): bad certificate format
> Fetching https://registry.npmjs.org/accepts/-/accepts-1.3.8.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/array.prototype.flatmap/-/array.prototype.flatmap-1.3.2.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/fastify-plugin/-/fastify-plugin-5.0.1.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/parseargs/-/parseargs-0.11.0.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/plugin-vue/-/plugin-vue-5.2.1.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/plugin-request-log/-/plugin-request-log-1.0.4.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/cliui/-/cliui-8.0.2.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/ansi-regex/-/ansi-regex-5.0.1.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/path-key/-/path-key-3.1.1.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/cross-spawn-promise/-/cross-spawn-promise-2.0.0.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/tracer/-/tracer-7.6.1.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/espree/-/espree-9.6.1.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/environment/-/environment-1.1.0.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/word-wrap/-/word-wrap-1.2.6.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/move-file/-/move-file-2.0.1.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/ajv-compiler/-/ajv-compiler-4.0.1.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/bluebird/-/bluebird-3.7.2.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/linux-riscv64/-/linux-riscv64-0.21.5.tgz failed (try 2/5): bad certificate format
> Fetching ***@***.***/runtime-core/-/runtime-core-3.5.13.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/accepts/-/accepts-1.3.8.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/array.prototype.flatmap/-/array.prototype.flatmap-1.3.2.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/global-agent/-/global-agent-3.0.0.tgz failed (try 2/5): bad certificate format
> Fetching https://registry.npmjs.org/fastify-plugin/-/fastify-plugin-5.0.1.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/plugin-vue/-/plugin-vue-5.2.1.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/path-key/-/path-key-3.1.1.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/plugin-request-log/-/plugin-request-log-1.0.4.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/ansi-regex/-/ansi-regex-5.0.1.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/cliui/-/cliui-8.0.2.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/cross-spawn-promise/-/cross-spawn-promise-2.0.0.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/espree/-/espree-9.6.1.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/environment/-/environment-1.1.0.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/parseargs/-/parseargs-0.11.0.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/tracer/-/tracer-7.6.1.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/runtime-core/-/runtime-core-3.5.13.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/word-wrap/-/word-wrap-1.2.6.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/bluebird/-/bluebird-3.7.2.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/ajv-compiler/-/ajv-compiler-4.0.1.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/fastify-plugin/-/fastify-plugin-5.0.1.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/global-agent/-/global-agent-3.0.0.tgz failed (try 3/5): bad certificate format
> Fetching ***@***.***/move-file/-/move-file-2.0.1.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/accepts/-/accepts-1.3.8.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/linux-riscv64/-/linux-riscv64-0.21.5.tgz failed (try 3/5): bad certificate format
> Fetching https://registry.npmjs.org/array.prototype.flatmap/-/array.prototype.flatmap-1.3.2.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/ansi-regex/-/ansi-regex-5.0.1.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/cross-spawn-promise/-/cross-spawn-promise-2.0.0.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/plugin-vue/-/plugin-vue-5.2.1.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/environment/-/environment-1.1.0.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/plugin-request-log/-/plugin-request-log-1.0.4.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/espree/-/espree-9.6.1.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/parseargs/-/parseargs-0.11.0.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/tracer/-/tracer-7.6.1.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/runtime-core/-/runtime-core-3.5.13.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/path-key/-/path-key-3.1.1.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/cliui/-/cliui-8.0.2.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/word-wrap/-/word-wrap-1.2.6.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/bluebird/-/bluebird-3.7.2.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/ajv-compiler/-/ajv-compiler-4.0.1.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/global-agent/-/global-agent-3.0.0.tgz failed (try 4/5): bad certificate format
> Fetching ***@***.***/move-file/-/move-file-2.0.1.tgz failed (try 4/5): bad certificate format
> Fetching https://registry.npmjs.org/accepts/-/accepts-1.3.8.tgz failed (try 5/5): bad certificate format
> Gave up on fetching https://registry.npmjs.org/accepts/-/accepts-1.3.8.tgz
> 
> *Additional context*
> 
> /No response/
> 
> 
> *System metadata*
> 
> * system: *"aarch64-darwin"*
> * host os: *Darwin 24.5.0, macOS 15.5*
> * multi-user?: *yes*
> * sandbox: *yes*
> * version: *nix-env (Lix, like Nix) 2.93.0 System type: aarch64-darwin Additional system types: x86_64-darwin Features: gc, signed-caches System configuration file: /etc/nix/nix.conf User configuration files: /Users/fugi/.config/nix/nix.conf:/etc/xdg/nix/nix.conf Store directory: /nix/store State directory: /nix/var/nix Data directory: /nix/store/0vn9444lszwlxrg98krrpyfdl4hgdzy6-lix-2.93.0/share*
> * nixpkgs: */nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source*
> 
> *Are you using nix-darwin?*
> 
> No, I am not using nix-darwin.
> 
> 
> *Notify maintainers*
> 
> @yuyuyureka[https://github.com/yuyuyureka] @flokli[https://github.com/flokli]
> 
> ----------------------------------------
> 
> *Note for maintainers:* Please tag this issue in your pull request description. (i.e. *Resolves #ISSUE*.)
> 
> 
> *I assert that this issue is relevant for Nixpkgs*
> 
> * ☑I assert that this is a bug and not a support request.
> * ☑I assert that this is not a duplicate of an existing issue[https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22].
> * ☑I assert that I have read the NixOS Code of Conduct[https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md] and agree to abide by it.
> 
> *Is this issue important to you?*
> 
> Add a 👍 reaction[https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/] to issues you find important[https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc].
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/issues/415328], or unsubscribe[https://github.com/notifications/unsubscribe-auth/BOHJVHEOV46COJT5MO7OQPD3CWOBLAVCNFSM6AAAAAB65E2F42VHI2DSMVQWIX3LMV43ASLTON2WKOZTGEZTANJWGE4DKNQ].
> You are receiving this because you were mentioned.
> [Tracking image][https://github.com/notifications/beacon/BOHJVHHVYKU6O5OB6ZXPOKL3CWOBLA5CNFSM6AAAAAB65E2F42WGG33NNVSW45C7OR4XAZNFJFZXG5LFVJRW63LNMVXHIX3JMTHLVGEVIA.gif]
>
