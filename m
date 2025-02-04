From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golink: 0-unstable-2024-01-26 -> 1.0.0
Date: Tue, 04 Feb 2025 02:25:17 +0000
Message-ID: <378928.c2632612293@nixpkgs.nixlore.dev>
In-Reply-To: <378928@nixpkgs.nixlore.dev>
References: <378928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378928#issuecomment-2632612293
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378928`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- golink
```console
$ nix log /nix/store/xzcp694hrwkhcra1bpzpa18grmla1n3v-golink-1.0.0.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yxfp846b64d1wlzgi6qrhivw939kx5w8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./cmd/golink
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /private/tmp/nix-build-golink-1.0.0.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x640
FAIL    github.com/tailscale/golink     0.363s
FAIL
```
