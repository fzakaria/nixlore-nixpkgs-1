From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-frr-exporter: 1.7.0 -> 1.8.0
Date: Fri, 25 Jul 2025 12:23:59 +0000
Message-ID: <423781.c3117588206@nixpkgs.nixlore.dev>
In-Reply-To: <423781@nixpkgs.nixlore.dev>
References: <423781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423781#issuecomment-3117588206
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423781`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16521759709

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-frr-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-frr-exporter

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prometheus-frr-exporter

---

Error logs: `x86_64-darwin`

prometheus-frr-exporter
<pre>Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./collector
Building subPackage ./internal/frrsockets
buildPhase completed in 1 minutes 23 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/tynany/frr_exporter/collector	0.622s
panic: listen unix /nix/build/nix-build-prometheus-frr-exporter-1.8.0.drv-7864-3242467669/zebra_mock.vty: bind: operation not permitted

goroutine 8 [running]:
github.com/tynany/frr_exporter/internal/frrsockets.mockSocket({0xc0000221e0, 0x55}, {0x5a3dafc, 0x1b})
	/nix/build/nix-build-prometheus-frr-exporter-1.8.0.drv-7864-3242467669/source/internal/frrsockets/frrsockets_test.go:55 +0x29d
created by github.com/tynany/frr_exporter/internal/frrsockets.TestExecuteCmd in goroutine 7
	/nix/build/nix-build-prometheus-frr-exporter-1.8.0.drv-7864-3242467669/source/internal/frrsockets/frrsockets_test.go:17 +0xeb
FAIL	github.com/tynany/frr_exporter/internal/frrsockets	0.339s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prometheus-frr-exporter

---

Error logs: `aarch64-darwin`

prometheus-frr-exporter
<pre>@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./collector
Building subPackage ./internal/frrsockets
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/tynany/frr_exporter/collector	0.014s
panic: listen unix /nix/build/nix-build-prometheus-frr-exporter-1.8.0.drv-3092-984009866/zebra_mock.vty: bind: operation not permitted

goroutine 8 [running]:
github.com/tynany/frr_exporter/internal/frrsockets.mockSocket({0x140000201e0, 0x54}, {0x10015acdb, 0x1b})
	/nix/build/nix-build-prometheus-frr-exporter-1.8.0.drv-3092-984009866/source/internal/frrsockets/frrsockets_test.go:55 +0x270
created by github.com/tynany/frr_exporter/internal/frrsockets.TestExecuteCmd in goroutine 7
	/nix/build/nix-build-prometheus-frr-exporter-1.8.0.drv-3092-984009866/source/internal/frrsockets/frrsockets_test.go:17 +0xe0
FAIL	github.com/tynany/frr_exporter/internal/frrsockets	0.020s
FAIL</pre>
