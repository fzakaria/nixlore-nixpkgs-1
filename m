From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shelfmark: 1.7.2 -> 1.8.0
Date: Fri, 11 Dec 2026 21:49:41 +0000
Message-ID: <600943.c7636010594@nixpkgs.nixlore.dev>
In-Reply-To: <600943@nixpkgs.nixlore.dev>
References: <600943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600943#issuecomment-7636010594
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211214941.D1opacPNqcsG4K7p4QWYWGsWjtQ-Zkn43ieue4cL7WM@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600943 --additional-package shelfmark.passthru.tests`
Commit: `38b32f1d7dd665ef9b8a5966ab6bacc7ec24edb6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- shelfmark.passthru.tests.shelfmark

  ✅ 1 package built:

- shelfmark

---

shelfmark.passthru.tests.shelfmark
<pre>machine # [   22.826558] shelfmark[866]: [2026-12-11 21:49:36 +0000] [866] [INFO] Worker exiting (pid: 866)
machine # [   22.941717] shelfmark[854]: [2026-12-11 21:49:37 +0000] [854] [ERROR] Worker (pid:866) exited with code 3.
machine # [   22.945290] shelfmark[854]: [2026-12-11 21:49:37 +0000] [854] [ERROR] Shutting down: Master
machine #
machine # curl: ([   22.948265] shelfmark[854]: [2026-12-11 21:49:37 +0000] [854] [ERROR] Reason: Worker failed to boot.
machine # 56) Recv failure: Connection reset by peer
[25.54s] machine: output:
[25.54s] !!! Test &quot;Health endpoint responds&quot; failed with error: &quot;command `curl --fail http://localhost:8084/api/health` failed (exit code 56)&quot;
[25.54s] !!! Traceback (most recent call last):
[25.54s] !!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
[25.54s] !!!     machine.succeed(&quot;curl --fail http://localhost:8084/api/health&quot;)
[25.54s] !!!
[25.54s] !!! RequestedAssertionFailed: command `curl --fail http://localhost:8084/api/health` failed (exit code 56)
[25.54s] cleanup
[25.54s] kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 45 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
machine # [2026-12-11T21:49:37Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-11T21:49:37Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-11T21:49:37Z INFO  virtiofsd] Client disconnected, shutting down
[25.68s] (finished: cleanup, in 0.14 seconds)</pre>
