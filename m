From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Thu, 31 Jul 2025 05:33:20 +0000
Message-ID: <417565.c3138613278@nixpkgs.nixlore.dev>
In-Reply-To: <417565@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#issuecomment-3138613278
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417565`

Logs: https://github.com/Iamanaws/nixpkgs-review-gha/actions/runs/16640619392

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- genai-toolbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- genai-toolbox

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- genai-toolbox

---

Error logs: `x86_64-darwin`

genai-toolbox
<pre>github.com/googleapis/genai-toolbox/tests/spanner: no non-test Go files in /nix/build/nix-build-genai-toolbox-0.7.0.drv-5064-3272630594/source/tests/spanner
Building subPackage ./tests/sqlite
github.com/googleapis/genai-toolbox/tests/sqlite: no non-test Go files in /nix/build/nix-build-genai-toolbox-0.7.0.drv-5064-3272630594/source/tests/sqlite
buildPhase completed in 4 minutes 34 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-genai-toolbox-0.7.0.drv-5064-3272630594/ in /nix/store/7hxqmxn0zlh1bbyw0bfdck3kw8rlivrk-genai-toolbox-0.7.0...
patching script interpreter paths in /nix/store/7hxqmxn0zlh1bbyw0bfdck3kw8rlivrk-genai-toolbox-0.7.0
stripping (with command strip and flags -S) in  /nix/store/7hxqmxn0zlh1bbyw0bfdck3kw8rlivrk-genai-toolbox-0.7.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.7.0 in the output of the command /nix/store/7hxqmxn0zlh1bbyw0bfdck3kw8rlivrk-genai-toolbox-0.7.0/bin/genai-toolbox --version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x70b</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- genai-toolbox

---

Error logs: `aarch64-darwin`

genai-toolbox
<pre>github.com/googleapis/genai-toolbox/tests/spanner: no non-test Go files in /nix/build/nix-build-genai-toolbox-0.7.0.drv-3754-323734631/source/tests/spanner
Building subPackage ./tests/sqlite
github.com/googleapis/genai-toolbox/tests/sqlite: no non-test Go files in /nix/build/nix-build-genai-toolbox-0.7.0.drv-3754-323734631/source/tests/sqlite
buildPhase completed in 56 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-genai-toolbox-0.7.0.drv-3754-323734631/ in /nix/store/srmml3lx0dfmpn32pqmnri4djpb54hy3-genai-toolbox-0.7.0...
patching script interpreter paths in /nix/store/srmml3lx0dfmpn32pqmnri4djpb54hy3-genai-toolbox-0.7.0
stripping (with command strip and flags -S) in  /nix/store/srmml3lx0dfmpn32pqmnri4djpb54hy3-genai-toolbox-0.7.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.7.0 in the output of the command /nix/store/srmml3lx0dfmpn32pqmnri4djpb54hy3-genai-toolbox-0.7.0/bin/genai-toolbox --version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x648</pre>
