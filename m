From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: 2025.03.02 -> 2025.06.08
Date: Fri, 11 Jul 2025 18:33:45 +0000
Message-ID: <421109.c3063328174@nixpkgs.nixlore.dev>
In-Reply-To: <421109@nixpkgs.nixlore.dev>
References: <421109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421109#issuecomment-3063328174
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421109`
Commit: `64880045c60cf093fa8a9f6256bc79a4d4bcc2e3`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xed

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- xed

---

Error logs: `x86_64-darwin`

xed
<pre>	BUILT: /private/tmp/nix-build-xed-2025.06.08.drv-0/source/obj/wkit/examples/obj/xed-util-dot-prep.o
[MBUILD WARNING] Command execution failed. Waiting for remaining jobs and exiting.
R: 2 P: 0 C: 22 E: 1 / 4 secs
[COMMAND     ] clang      -m64  -Wl,-z,relro,-z,now -z noexecstack  -o obj/wkit/examples/obj/xed-dec-ild obj/wkit/examples/obj/xed-dec-ild.o obj/wkit/lib/libxed-ild.a
[EXIT_STATUS ] 1
[STDERR]
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)

[MBUILD WARNING] Command execution failed. Waiting for remaining jobs and exiting.
R: 1 P: 0 C: 23 E: 2 / 4 secs
[COMMAND     ] clang      -m64  -Wl,-z,relro,-z,now -z noexecstack  -o obj/wkit/examples/obj/xed-enc-direct obj/wkit/examples/obj/xed-enc-direct.o obj/wkit/lib/libxed.a
[EXIT_STATUS ] 1
[STDERR]
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)

R: 0 P: 0 C: 24 E: 2 / 5 secs
	BUILT: /private/tmp/nix-build-xed-2025.06.08.drv-0/source/obj/wkit/examples/obj/xed-examples-util.o
ABORT: XED EXAMPLES build failed</pre>
