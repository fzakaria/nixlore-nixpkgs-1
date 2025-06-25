From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Wed, 25 Jun 2025 15:17:58 +0000
Message-ID: <388787.c3005173524@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#issuecomment-3005173524
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388787`

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/15880248436

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- unity-test
- unity-test.dev

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- unity-test
- unity-test.dev

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- unity-test
- unity-test.dev

---

Error logs: `x86_64-darwin`

unity-test
<pre>    localedir        : /nix/store/60jc32i6i77hvwcvqlhc3lrg45drb3r7-unity-test-2.6.1/share/locale
    mandir           : /nix/store/60jc32i6i77hvwcvqlhc3lrg45drb3r7-unity-test-2.6.1/share/man
    prefix           : /nix/store/60jc32i6i77hvwcvqlhc3lrg45drb3r7-unity-test-2.6.1
    sbindir          : /nix/store/60jc32i6i77hvwcvqlhc3lrg45drb3r7-unity-test-2.6.1/sbin
    support_double   : false
    wrap_mode        : nodownload

Found ninja-1.12.1 at /nix/store/npg4pj5np9rr812mr36j7bam8drxq6py-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4
[1/2] Compiling C object libunity.a.p/src_unity.c.o
[2/2] Linking static target libunity.a
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
rake aborted!
Don't know how to build task 'config:clang_strict' (See the list of available tasks with `rake --tasks`)
/nix/store/iimqqfjn0irv17dkg43vzram8dsz8fii-ruby3.3-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
(See full trace by running task with --trace)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- unity-test
- unity-test.dev
