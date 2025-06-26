From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyairnow: 1.2.2 -> 1.3.1
Date: Thu, 26 Jun 2025 10:29:46 +0000
Message-ID: <420145.c3008002356@nixpkgs.nixlore.dev>
In-Reply-To: <420145@nixpkgs.nixlore.dev>
References: <420145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420145#issuecomment-3008002356
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420145`
Commit: `90da07cdb2b158b8a8c4b744515b62fc11ef1d69`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.airnow

  :white_check_mark: 4 packages built:

- python312Packages.pyairnow
- python312Packages.pyairnow.dist
- python313Packages.pyairnow
- python313Packages.pyairnow.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.airnow
<pre>INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=25, family=2, type=1, proto=0, laddr=('127.0.0.1', 43211)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [26/Jun/2025:10:19:49 +0000] "GET /api/diagnostics/config_entry/3bd2acb0e4f0476d40865546d0d91921 HTTP/1.1" 200 2230 "-" "Python/3.13 aiohttp/3.12.10"
------------------------------ Captured log call -------------------------------
2025-06-26 10:19:49.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded airnow from homeassistant.components.airnow
2025-06-26 10:19:49.001 INFO     MainThread homeassistant.setup:setup.py:394 Setting up airnow
2025-06-26 10:19:49.003 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded diagnostics from homeassistant.components.diagnostics
2025-06-26 10:19:49.004 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2025-06-26 10:19:49.005 INFO     MainThread homeassistant.setup:setup.py:394 Setting up http
2025-06-26 10:19:49.010 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2025-06-26 10:19:49.011 INFO     MainThread homeassistant.setup:setup.py:394 Setting up diagnostics
2025-06-26 10:19:49.015 INFO     MainThread asyncio:base_events.py:1653 <Server sockets=(<asyncio.TransportSocket fd=25, family=2, type=1, proto=0, laddr=('127.0.0.1', 43211)>,)> is serving
2025-06-26 10:19:49.085 INFO     MainThread aiohttp.access:web_log.py:214 127.0.0.1 [26/Jun/2025:10:19:49 +0000] "GET /api/diagnostics/config_entry/3bd2acb0e4f0476d40865546d0d91921 HTTP/1.1" 200 2230 "-" "Python/3.13 aiohttp/3.12.10"
--------------------------- snapshot report summary ----------------------------
1 snapshot failed.
=========================== short test summary info ============================
FAILED tests/components/airnow/test_diagnostics.py::test_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 9 passed in 0.45s ==========================</pre>
