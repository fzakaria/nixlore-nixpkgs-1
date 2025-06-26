From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.demetriek: 1.2.0 -> 1.3.0
Date: Thu, 26 Jun 2025 10:18:16 +0000
Message-ID: <420180.c3007971340@nixpkgs.nixlore.dev>
In-Reply-To: <420180@nixpkgs.nixlore.dev>
References: <420180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420180#issuecomment-3007971340
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420180`
Commit: `3d75ec0a5d39c6a8c732f967c70f9f08093e5206`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.lametric

  :white_check_mark: 4 packages built:

- python312Packages.demetriek
- python312Packages.demetriek.dist
- python313Packages.demetriek
- python313Packages.demetriek.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.lametric
<pre>2025-06-26 10:16:30.277 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded notify from homeassistant.components.notify
2025-06-26 10:16:30.278 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded repairs from homeassistant.components.repairs
2025-06-26 10:16:30.278 INFO     MainThread homeassistant.setup:setup.py:394 Setting up repairs
2025-06-26 10:16:30.279 INFO     MainThread homeassistant.setup:setup.py:394 Setting up notify
2025-06-26 10:16:30.279 INFO     MainThread homeassistant.components.notify:legacy.py:94 Setting up notify.lametric
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:<Server sockets=(<asyncio.TransportSocket fd=25, family=2, type=1, proto=0, laddr=('127.0.0.1', 36549)>,)> is serving
INFO:aiohttp.access:127.0.0.1 [26/Jun/2025:10:16:30 +0000] "GET /api/diagnostics/config_entry/01JYNVTA9DN630DK7D547Y69D5 HTTP/1.1" 200 2698 "-" "Python/3.13 aiohttp/3.12.10"
------------------------------ Captured log call -------------------------------
2025-06-26 10:16:30.282 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded diagnostics from homeassistant.components.diagnostics
2025-06-26 10:16:30.283 INFO     MainThread homeassistant.setup:setup.py:394 Setting up diagnostics
2025-06-26 10:16:30.285 INFO     MainThread asyncio:base_events.py:1653 <Server sockets=(<asyncio.TransportSocket fd=25, family=2, type=1, proto=0, laddr=('127.0.0.1', 36549)>,)> is serving
2025-06-26 10:16:30.360 INFO     MainThread aiohttp.access:web_log.py:214 127.0.0.1 [26/Jun/2025:10:16:30 +0000] "GET /api/diagnostics/config_entry/01JYNVTA9DN630DK7D547Y69D5 HTTP/1.1" 200 2698 "-" "Python/3.13 aiohttp/3.12.10"
--------------------------- snapshot report summary ----------------------------
1 snapshot failed.
=========================== short test summary info ============================
FAILED tests/components/lametric/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 53 passed in 2.85s =========================</pre>
