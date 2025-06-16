From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 8.0.0 -> 8.1.1
Date: Mon, 16 Jun 2025 16:31:06 +0000
Message-ID: <417225.c2977293403@nixpkgs.nixlore.dev>
In-Reply-To: <417225@nixpkgs.nixlore.dev>
References: <417225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417225#issuecomment-2977293403
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417225`
Commit: `8aa7813a643762c7f43eca79dbb4c8f1433cda90`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 1 package built:

- rqbit

---

Error logs: `x86_64-linux`

tests.fetchtorrent.http-link-rqbit
<pre>2025-06-16T16:29:03.932377Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 27, dead: 5, known: 32}
2025-06-16T16:29:04.933596Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 27, dead: 11, known: 38}
2025-06-16T16:29:05.934571Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 7, dead: 31, known: 38}
2025-06-16T16:29:06.935065Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 3, dead: 37, known: 40}
2025-06-16T16:29:07.936788Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 7, dead: 37, known: 44}
2025-06-16T16:29:08.937893Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 13, dead: 42, known: 55}
2025-06-16T16:29:09.938373Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 9, dead: 46, known: 56}
2025-06-16T16:29:10.939346Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 3, dead: 52, known: 56}
2025-06-16T16:29:11.940155Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 3, dead: 52, known: 56}
2025-06-16T16:29:12.941056Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 5, dead: 50, known: 56}
2025-06-16T16:29:13.942818Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 4, dead: 49, known: 56}
2025-06-16T16:29:14.943109Z  INFO rqbit: [0]: 14.14% (7.56Mi / 53.47Mi), ↓0.42 MiB/s, ↑0.00 MiB/s (0), ETA: 120.961s, {live: 4, queued: 6, dead: 46, known: 56}
2025-06-16T16:29:15.944197Z  INFO rqbit: [0]: 64.64% (34.56Mi / 53.47Mi), ↓5.46 MiB/s, ↑0.00 MiB/s (0), ETA: 4.806s, {live: 5, queued: 6, dead: 45, known: 56}
2025-06-16T16:29:16.945318Z  INFO rqbit: [0]: 91.58% (48.97Mi / 53.47Mi), ↓9.57 MiB/s, ↑0.00 MiB/s (0), ETA: 614ms, {live: 6, queued: 7, dead: 43, known: 56}
2025-06-16T16:29:17.946162Z  INFO rqbit: [0]: 95.09% (50.84Mi / 53.47Mi), ↓10.23 MiB/s, ↑0.00 MiB/s (0), ETA: 256ms, {live: 6, queued: 10, dead: 40, known: 56}
2025-06-16T16:29:18.947130Z  INFO rqbit: [0]: 95.09% (50.84Mi / 53.47Mi), ↓10.32 MiB/s, ↑0.00 MiB/s (0), ETA: 254ms, {live: 6, queued: 10, dead: 40, known: 56}
2025-06-16T16:29:19.948006Z  INFO rqbit: [0]: 95.56% (51.09Mi / 53.47Mi), ↓10.08 MiB/s, ↑0.00 MiB/s (0), ETA: 235ms, {live: 7, queued: 6, dead: 43, known: 56}
2025-06-16T16:29:20.949686Z  INFO rqbit: [0]: 95.79% (51.22Mi / 53.47Mi), ↓5.07 MiB/s, ↑0.00 MiB/s (0), ETA: 444ms, {live: 7, queued: 4, dead: 45, known: 56}
2025-06-16T16:29:21.392276Z  INFO torrent{id=0}:manage_peer{peer="89.182.126.157:15594"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-06-16T16:29:21.392299Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-06-16T16:29:02.891340Z  INFO rqbit: increased open file limit limit=1048576
2025-06-16T16:29:02.910058Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:54368/: error sending request
2025-06-16T16:29:02.910107Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-06-16T16:29:02.910125Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:37243
2025-06-16T16:29:02.910128Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d04536ac9595187f2c9037a92
2025-06-16T16:29:02.925404Z  INFO rqbit: starting HTTP API at http://127.0.0.1:54368
2025-06-16T16:29:02.975718Z  WARN upnp_forward{port=4240}:upnp_endpoint{location=http://192.168.178.1:49000/igddesc.xml}:device{device="FRITZ!Box 6660 Cable"}:device{device="WANDevice - FRITZ!Box 6660 Cable"}:device{device="WANConnectionDevice - FRITZ!Box 6660 Cable"}:service{url="/igdupnp/control/WANIPConn1"}:manage_port{port=4240}: librqbit_upnp: failed to forward port: failed port forwarding: 500 Internal Server Error
2025-06-16T16:29:03.712021Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-06-16T16:29:03.712033Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-06-16T16:29:03.712338Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-06-16T16:29:03.926519Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 28, dead: 3, known: 31}
2025-06-16T16:29:04.927681Z  INFO rqbit: [0]: 2.81% (1.50Mi / 53.47Mi), ↓0.62 MiB/s, ↑0.00 MiB/s (0), ETA: 84.778s, {live: 7, queued: 30, dead: 5, known: 42}
2025-06-16T16:29:05.928281Z  INFO rqbit: [0]: 43.36% (23.18Mi / 53.47Mi), ↓8.75 MiB/s, ↑0.00 MiB/s (0), ETA: 4.189s, {live: 7, queued: 14, dead: 26, known: 47}
2025-06-16T16:29:06.929927Z  INFO rqbit: [0]: 92.10% (49.25Mi / 53.47Mi), ↓15.91 MiB/s, ↑0.00 MiB/s (0), ETA: 505ms, {live: 7, queued: 12, dead: 36, known: 55}
2025-06-16T16:29:07.931232Z  INFO rqbit: [0]: 96.49% (51.59Mi / 53.47Mi), ↓13.86 MiB/s, ↑0.00 MiB/s (0), ETA: 139ms, {live: 7, queued: 6, dead: 42, known: 55}
2025-06-16T16:29:08.932936Z  INFO rqbit: [0]: 97.08% (51.91Mi / 53.47Mi), ↓11.15 MiB/s, ↑0.00 MiB/s (0), ETA: 145ms, {live: 7, queued: 0, dead: 48, known: 55}
2025-06-16T16:29:09.933753Z  INFO rqbit: [0]: 97.66% (52.22Mi / 53.47Mi), ↓11.08 MiB/s, ↑0.00 MiB/s (0), ETA: 118ms, {live: 7, queued: 0, dead: 48, known: 55}
2025-06-16T16:29:10.934748Z  INFO rqbit: [0]: 98.13% (52.47Mi / 53.47Mi), ↓7.76 MiB/s, ↑0.00 MiB/s (0), ETA: 136ms, {live: 7, queued: 1, dead: 47, known: 55}
2025-06-16T16:29:11.617372Z  INFO torrent{id=0}:manage_peer{peer="69.61.175.199:5988"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-06-16T16:29:11.617394Z  INFO rqbit: All downloads completed, exiting</pre>
