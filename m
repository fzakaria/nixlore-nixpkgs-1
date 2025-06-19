From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: Fix broken build
Date: Thu, 19 Jun 2025 04:32:12 +0000
Message-ID: <418038.c2986564198@nixpkgs.nixlore.dev>
In-Reply-To: <418038@nixpkgs.nixlore.dev>
References: <418038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418038#issuecomment-2986564198
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418038`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/15749403956

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 8 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 8 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- wapiti
- wapiti.dist

  :white_check_mark: 2 packages built:

- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist

---

Error logs: `x86_64-darwin`

mitmproxy
<pre>    await getter
GeneratorExit

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.13-mitmproxy-12.1.1.drv-0/source/mitmproxy/addons/clientplayback.py", line 176, in playback
    self.inflight = await self.queue.get()
                    ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/asyncio/queues.py", line 188, in get
    getter.cancel()  # Just in case getter is not done yet.
    ~~~~~~~~~~~~~^^
  File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/asyncio/base_events.py", line 833, in call_soon
    self._check_closed()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/asyncio/base_events.py", line 556, in _check_closed
    raise RuntimeError('Event loop is closed')
RuntimeError: Event loop is closed
FAILED test/mitmproxy/proxy/test_mode_servers.py::test_tcp_start_stop - PermissionError: [Errno 1] Operation not permitted
==== 3 failed, 1726 passed, 1 skipped, 87 deselected, 59 warnings in 39.01s ====</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- wapiti
- wapiti.dist
