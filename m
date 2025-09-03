From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opentalk: init at 25.1.3
Date: Wed, 03 Sep 2025 14:16:51 +0000
Message-ID: <419925.c3249455016@nixpkgs.nixlore.dev>
In-Reply-To: <419925@nixpkgs.nixlore.dev>
References: <419925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419925#issuecomment-3249455016
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419925`
Commit: [`11fc49c085c1ae96df15716c937280fc032c635e`](https://github.com/NixOS/nixpkgs/commit/11fc49c085c1ae96df15716c937280fc032c635e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11fc49c085c1ae96df15716c937280fc032c635e..pull/419925/head))
Merge: [`33d4806a2b0a6c2e7e8632e0a3c53c8624e02feb`](https://github.com/NixOS/nixpkgs/commit/33d4806a2b0a6c2e7e8632e0a3c53c8624e02feb)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17432884726

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- opentalk-web-frontend

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- opentalk-controller
- opentalk-obelisk
- opentalk-recorder
- opentalk-smtp-mailer

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- opentalk-web-frontend

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- opentalk-controller
- opentalk-obelisk
- opentalk-recorder
- opentalk-smtp-mailer

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- opentalk-web-frontend

  :x: 1 package failed to build:

- opentalk-recorder

  :white_check_mark: 3 packages built:

- opentalk-controller
- opentalk-obelisk
- opentalk-smtp-mailer

---

Error logs: `x86_64-darwin`

opentalk-recorder
<pre>test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 47 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-build-opentalk-recorder-0.14.1.drv-6913-3531173117/ in /nix/store/csqyl6vs67yd93q78nx7h75g74qkk4f7-opentalk-recorder-0.14.1...
patching script interpreter paths in /nix/store/csqyl6vs67yd93q78nx7h75g74qkk4f7-opentalk-recorder-0.14.1
stripping (with command strip and flags -S) in  /nix/store/csqyl6vs67yd93q78nx7h75g74qkk4f7-opentalk-recorder-0.14.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.14.1 in the output of the command /nix/store/csqyl6vs67yd93q78nx7h75g74qkk4f7-opentalk-recorder-0.14.1/bin/opentalk-recorder --version
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- opentalk-web-frontend

  :x: 1 package failed to build:

- opentalk-recorder

  :white_check_mark: 3 packages built:

- opentalk-controller
- opentalk-obelisk
- opentalk-smtp-mailer

---

Error logs: `aarch64-darwin`

opentalk-recorder
<pre>	4   libdispatch.dylib                   0x000000019808485c _dispatch_client_callout + 16
	5   libdispatch.dylib                   0x000000019806da28 _dispatch_once_callout + 32
	6   AppKit                              0x000000019c2231f0 +[NSAppearance _aquaAppearance] + 60
	7   AppKit                              0x000000019c201c94 +[NSAppearance appearanceNamed:] + 32
	8   AppKit                              0x000000019c2012e4 -[NSSystemAppearanceProxy init] + 124
	9   AppKit                              0x000000019c201258 __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
	10  libdispatch.dylib                   0x000000019808485c _dispatch_client_callout + 16
	11  libdispatch.dylib                   0x000000019806da28 _dispatch_once_callout + 32
	12  AppKit                              0x000000019c201234 +[NSSystemAppearanceProxy systemProxy] + 60
	13  AppKit                              0x000000019c2011c4 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 32
	14  AppKit                              0x000000019c1fee1c -[NSApplication init] + 908
	15  AppKit                              0x000000019c1fe8c4 +[NSApplication sharedApplication] + 128
	16  opentalk-recorder                   0x00000001029691e8 _ZN17opentalk_recorder4main17h2cd21879ed682285E + 40
	17  opentalk-recorder                   0x000000010280a3dc _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4ceb2689738e5657E + 12
	18  opentalk-recorder                   0x000000010296dc6c _ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hcd9099305f8c6da2E + 16
	19  opentalk-recorder                   0x00000001036bfef8 _ZN3std2rt19lang_start_internal17h90933d75e0b384a0E + 140
	20  opentalk-recorder                   0x000000010296bb40 main + 52
	21  dyld                                0x0000000197e82b98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException</pre>
