From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spire: 1.12.3 -> 1.12.4
Date: Wed, 02 Jul 2025 10:18:16 +0000
Message-ID: <421718.c3027293618@nixpkgs.nixlore.dev>
In-Reply-To: <421718@nixpkgs.nixlore.dev>
References: <421718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421718#issuecomment-3027293618
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421718`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16021892903

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- spire
- spire-agent (spire-agent.agent, spire-agent.server, spire.agent)
- spire-server (spire-server.agent, spire-server.server, spire.server)

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- spire
- spire-agent (spire-agent.agent, spire-agent.server, spire.agent)
- spire-server (spire-server.agent, spire-server.server, spire.server)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- spire
- spire-agent (spire-agent.agent, spire-agent.server, spire.agent)
- spire-server (spire-server.agent, spire-server.server, spire.server)

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- spire
- spire-agent (spire-agent.agent, spire-agent.server, spire.agent)
- spire-server (spire-server.agent, spire-server.server, spire.server)

---

Error logs: `aarch64-darwin`

spire
<pre>ok  	github.com/spiffe/spire/pkg/agent/attestor/node	0.133s
ok  	github.com/spiffe/spire/pkg/agent/attestor/workload	0.034s
ok  	github.com/spiffe/spire/pkg/agent/catalog	0.029s
ok  	github.com/spiffe/spire/pkg/agent/client	0.020s
ok  	github.com/spiffe/spire/pkg/agent/common/cgroups	0.006s
ok  	github.com/spiffe/spire/pkg/agent/common/sigstore	0.020s
ok  	github.com/spiffe/spire/pkg/agent/endpoints	0.542s
ok  	github.com/spiffe/spire/pkg/agent/endpoints/sdsv3	0.103s
ok  	github.com/spiffe/spire/pkg/agent/endpoints/workload	0.071s
--- FAIL: TestHappyPathWithoutSyncNorRotation (0.01s)
    manager_test.go:2040:
        	Error Trace:	/private/tmp/nix-build-spire-1.12.4.drv-0/source/pkg/agent/manager/manager_test.go:2040
        	            				/private/tmp/nix-build-spire-1.12.4.drv-0/source/pkg/agent/manager/manager_test.go:2045
        	            				/private/tmp/nix-build-spire-1.12.4.drv-0/source/pkg/agent/manager/manager_test.go:226
        	Error:      	Received unexpected error:
        	            	failed to fetch authorized entries: rpc error: code = Unavailable desc = connection error: desc = "transport: Error while dialing: dial tcp 127.0.0.1:49337: connect: operation not permitted"
        	Test:       	TestHappyPathWithoutSyncNorRotation
FAIL
FAIL	github.com/spiffe/spire/pkg/agent/manager	0.734s
FAIL</pre>
