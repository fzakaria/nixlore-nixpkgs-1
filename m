From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudprober: init at 0.14.0
Date: Tue, 27 May 2025 10:58:19 +0000
Message-ID: <406437.c2912086538@nixpkgs.nixlore.dev>
In-Reply-To: <406437@nixpkgs.nixlore.dev>
References: <406437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406437#issuecomment-2912086538
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406437`

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/15273181308

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cloudprober

---

Error logs: `x86_64-linux`

cloudprober
<pre>time=2025-05-27T10:57:01.821Z level=INFO source=surfacers/internal/prometheus/prometheus.go:180 msg="Context canceled, stopping the input/output processing loop." system=cloudprober surfacer=prometheus
time=2025-05-27T10:57:01.822Z level=INFO source=surfacers/internal/prometheus/prometheus.go:204 msg="Initialized prometheus exporter at the URL: /metrics" system=cloudprober surfacer=prometheus
time=2025-05-27T10:57:01.822Z level=INFO source=surfacers/internal/probestatus/probestatus.go:210 msg="Initialized status surfacer at the URL: /status" system=cloudprober surfacer=probestatus
time=2025-05-27T10:57:01.822Z level=INFO source=prober/serviceimpl.go:113 msg="RemoveProbe called with: test-probe-for-remove"
time=2025-05-27T10:57:01.822Z level=INFO source=prober/serviceimpl.go:71 msg="AddProbe called"
time=2025-05-27T10:57:01.822Z level=ERROR source=internal/sysvars/sysvars.go:56 msg="sysVars is nil. sysvars.GetVar was called before sysvars.Init."
time=2025-05-27T10:57:01.822Z level=INFO source=internal/sysvars/sysvars.go:201 msg="1748343421 labels=ptype=sysvars,probe=sysvars start_timestamp=\"-62135596800\""
time=2025-05-27T10:57:01.822Z level=INFO source=prober/prober.go:119 msg="Creating a EXTENSION probe: test-probe-for-remove"
time=2025-05-27T10:57:01.822Z level=INFO source=prober/serviceimpl.go:113 msg="RemoveProbe called with: test-probe-for-remove"
time=2025-05-27T10:57:01.822Z level=INFO source=surfacers/internal/probestatus/probestatus.go:163 msg="Context canceled, stopping the input/output processing loop." system=cloudprober surfacer=probestatus
time=2025-05-27T10:57:01.822Z level=INFO source=surfacers/internal/prometheus/prometheus.go:180 msg="Context canceled, stopping the input/output processing loop." system=cloudprober surfacer=prometheus
time=2025-05-27T10:57:01.822Z level=ERROR source=internal/sysvars/sysvars.go:56 msg="sysVars is nil. sysvars.GetVar was called before sysvars.Init."
time=2025-05-27T10:57:01.823Z level=INFO source=prober/prober.go:119 msg="Creating a PING probe: test-probe-1"
time=2025-05-27T10:57:01.823Z level=WARN source=targets/resolver/resolver.go:90 msg="Resolve Error: lookup manugarg.com on [::1]:53: read udp [::1]:56275->[::1]:53: read: connection refused" system=cloudprober component=global-resolver name=manugarg.com time_elapsed=560.829µs timeout=5s backend_server="" backend_network=""
time=2025-05-27T10:57:01.823Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: manugarg.com. Err: lookup manugarg.com on [::1]:53: read udp [::1]:56275->[::1]:53: read: connection refused" system=cloudprober probe=test-probe-1
--- FAIL: TestSaveProbesConfig (0.00s)
    serviceimpl_test.go:208: error while initializing prober: error while adding probe 'test-probe-1': rpc error: code = Unknown desc = socket: permission denied
FAIL
FAIL	github.com/cloudprober/cloudprober/prober	1.020s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cloudprober

---

Error logs: `aarch64-linux`

cloudprober
<pre>time=2025-05-27T10:56:33.077Z level=INFO source=surfacers/internal/probestatus/probestatus.go:163 msg="Context canceled, stopping the input/output processing loop." system=cloudprober surfacer=probestatus
time=2025-05-27T10:56:33.077Z level=INFO source=surfacers/internal/prometheus/prometheus.go:204 msg="Initialized prometheus exporter at the URL: /metrics" system=cloudprober surfacer=prometheus
time=2025-05-27T10:56:33.077Z level=INFO source=surfacers/internal/probestatus/probestatus.go:210 msg="Initialized status surfacer at the URL: /status" system=cloudprober surfacer=probestatus
time=2025-05-27T10:56:33.077Z level=INFO source=prober/serviceimpl.go:113 msg="RemoveProbe called with: test-probe-for-remove"
time=2025-05-27T10:56:33.077Z level=INFO source=prober/serviceimpl.go:71 msg="AddProbe called"
time=2025-05-27T10:56:33.077Z level=ERROR source=internal/sysvars/sysvars.go:56 msg="sysVars is nil. sysvars.GetVar was called before sysvars.Init."
time=2025-05-27T10:56:33.077Z level=INFO source=prober/prober.go:119 msg="Creating a EXTENSION probe: test-probe-for-remove"
time=2025-05-27T10:56:33.077Z level=INFO source=internal/sysvars/sysvars.go:201 msg="1748343393 labels=ptype=sysvars,probe=sysvars start_timestamp=\"-62135596800\""
time=2025-05-27T10:56:33.078Z level=INFO source=prober/serviceimpl.go:113 msg="RemoveProbe called with: test-probe-for-remove"
time=2025-05-27T10:56:33.078Z level=INFO source=surfacers/internal/probestatus/probestatus.go:163 msg="Context canceled, stopping the input/output processing loop." system=cloudprober surfacer=probestatus
time=2025-05-27T10:56:33.078Z level=INFO source=surfacers/internal/prometheus/prometheus.go:180 msg="Context canceled, stopping the input/output processing loop." system=cloudprober surfacer=prometheus
time=2025-05-27T10:56:33.078Z level=ERROR source=internal/sysvars/sysvars.go:56 msg="sysVars is nil. sysvars.GetVar was called before sysvars.Init."
time=2025-05-27T10:56:33.078Z level=INFO source=prober/prober.go:119 msg="Creating a PING probe: test-probe-1"
time=2025-05-27T10:56:33.078Z level=WARN source=targets/resolver/resolver.go:90 msg="Resolve Error: lookup manugarg.com on [::1]:53: read udp [::1]:48526->[::1]:53: read: connection refused" system=cloudprober component=global-resolver name=manugarg.com time_elapsed=327.977µs timeout=5s backend_server="" backend_network=""
time=2025-05-27T10:56:33.078Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: manugarg.com. Err: lookup manugarg.com on [::1]:53: read udp [::1]:48526->[::1]:53: read: connection refused" system=cloudprober probe=test-probe-1
--- FAIL: TestSaveProbesConfig (0.00s)
    serviceimpl_test.go:208: error while initializing prober: error while adding probe 'test-probe-1': rpc error: code = Unknown desc = socket: permission denied
FAIL
FAIL	github.com/cloudprober/cloudprober/prober	1.020s
FAIL</pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- cloudprober

---

Error logs: `x86_64-darwin`

cloudprober
<pre>time=2025-05-27T10:57:48.102Z level=WARN source=probes/ping/ping.go:416 msg="Not a valid ICMP echo reply packet from: localhost"
time=2025-05-27T10:57:48.103Z level=ERROR source=probes/ping/ping.go:299 msg="write udp [::]:0->[2607:f8b0:4005:811::2004]:0: sendto: no route to host"
time=2025-05-27T10:57:48.103Z level=ERROR source=probes/ping/ping.go:299 msg="write udp [::]:0->[2001:4998:18:800::4002]:0: sendto: no route to host"
time=2025-05-27T10:57:48.103Z level=ERROR source=probes/ping/ping.go:299 msg="write udp [::]:0->[2a03:2880:f158:181:face:b00c:0:25de]:0: sendto: no route to host"
--- FAIL: TestRunProbeRealICMP (1.10s)
    --- FAIL: TestRunProbeRealICMP/DGRAM_6 (0.08s)
        ping_test.go:431: target: 2606:4700:4700::1111, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: 2001:4860:4860::8888, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: localhost, sent: 2, received: 2, total_rtt: 0.127
        ping_test.go:431: target: www.google.com, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: www.yahoo.com, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: www.facebook.com, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:438: total success: 2, expected: 12
time=2025-05-27T10:57:48.116Z level=WARN source=targets/resolver/resolver.go:90 msg="Resolve Error: lookup test.com: no such host" system=cloudprober component=global-resolver name=test.com time_elapsed=6.673783ms timeout=5s backend_server="" backend_network=""
time=2025-05-27T10:57:48.116Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: test.com. Err: lookup test.com: no such host"
time=2025-05-27T10:57:48.116Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: test.com. Err: lookup test.com: no such host"
time=2025-05-27T10:57:48.116Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: test.com. Err: lookup test.com: no such host"
FAIL
FAIL	github.com/cloudprober/cloudprober/probes/ping	2.056s
FAIL</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cloudprober

---

Error logs: `aarch64-darwin`

cloudprober
<pre>time=2025-05-27T10:55:10.569Z level=WARN source=probes/ping/ping.go:416 msg="Not a valid ICMP echo reply packet from: localhost"
time=2025-05-27T10:55:10.571Z level=ERROR source=probes/ping/ping.go:299 msg="write udp [::]:0->[2607:f8b0:4004:c1b::68]:0: sendto: no route to host"
time=2025-05-27T10:55:10.571Z level=ERROR source=probes/ping/ping.go:299 msg="write udp [::]:0->[2001:4998:60:807::2]:0: sendto: no route to host"
time=2025-05-27T10:55:10.571Z level=ERROR source=probes/ping/ping.go:299 msg="write udp [::]:0->[2a03:2880:f158:181:face:b00c:0:25de]:0: sendto: no route to host"
--- FAIL: TestRunProbeRealICMP (1.20s)
    --- FAIL: TestRunProbeRealICMP/DGRAM_6 (0.12s)
        ping_test.go:431: target: 2606:4700:4700::1111, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: 2001:4860:4860::8888, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: localhost, sent: 2, received: 2, total_rtt: 0.118
        ping_test.go:431: target: www.google.com, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: www.yahoo.com, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:431: target: www.facebook.com, sent: 2, received: 0, total_rtt: 0.000
        ping_test.go:438: total success: 2, expected: 12
time=2025-05-27T10:55:10.624Z level=WARN source=targets/resolver/resolver.go:90 msg="Resolve Error: lookup test.com: no such host" system=cloudprober component=global-resolver name=test.com time_elapsed=27.989042ms timeout=5s backend_server="" backend_network=""
time=2025-05-27T10:55:10.624Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: test.com. Err: lookup test.com: no such host"
time=2025-05-27T10:55:10.624Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: test.com. Err: lookup test.com: no such host"
time=2025-05-27T10:55:10.624Z level=WARN source=probes/ping/ping.go:233 msg="Bad target: test.com. Err: lookup test.com: no such host"
FAIL
FAIL	github.com/cloudprober/cloudprober/probes/ping	2.193s
FAIL</pre>
