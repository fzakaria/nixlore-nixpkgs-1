From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Wed, 09 Jul 2025 16:54:45 +0000
Message-ID: <423837.c3053352795@nixpkgs.nixlore.dev>
In-Reply-To: <423837@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#issuecomment-3053352795
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423837`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16175243097

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 16 packages built:

- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---

Error logs: `x86_64-linux`

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-09T16:51:45.172120Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 1, dead: 26, known: 28}
2025-07-09T16:51:46.173530Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 1, dead: 26, known: 28}
2025-07-09T16:51:47.174846Z  INFO rqbit: [0]: 3.86% (2.06Mi / 53.47Mi), ↓0.05 MiB/s, ↑0.00 MiB/s (0), ETA: 1138.503s, {live: 1, queued: 1, dead: 26, known: 28}
2025-07-09T16:51:48.176470Z  INFO rqbit: [0]: 10.17% (5.43Mi / 53.47Mi), ↓0.73 MiB/s, ↑0.00 MiB/s (0), ETA: 68.549s, {live: 2, queued: 0, dead: 26, known: 28}
2025-07-09T16:51:49.178494Z  INFO rqbit: [0]: 15.66% (8.37Mi / 53.47Mi), ↓1.32 MiB/s, ↑0.00 MiB/s (0), ETA: 35.41s, {live: 3, queued: 0, dead: 25, known: 28}
2025-07-09T16:51:50.179483Z  INFO rqbit: [0]: 22.91% (12.25Mi / 53.47Mi), ↓1.95 MiB/s, ↑0.00 MiB/s (0), ETA: 22.456s, {live: 3, queued: 0, dead: 25, known: 28}
2025-07-09T16:51:51.180766Z  INFO rqbit: [0]: 28.64% (15.31Mi / 53.47Mi), ↓2.70 MiB/s, ↑0.00 MiB/s (0), ETA: 14.806s, {live: 3, queued: 9, dead: 25, known: 37}
2025-07-09T16:51:52.181623Z  INFO rqbit: [0]: 35.30% (18.87Mi / 53.47Mi), ↓3.34 MiB/s, ↑0.00 MiB/s (0), ETA: 10.947s, {live: 3, queued: 15, dead: 23, known: 41}
2025-07-09T16:51:53.183231Z  INFO rqbit: [0]: 41.73% (22.31Mi / 53.47Mi), ↓3.31 MiB/s, ↑0.00 MiB/s (0), ETA: 10.08s, {live: 3, queued: 17, dead: 30, known: 50}
2025-07-09T16:51:54.183487Z  INFO rqbit: [0]: 48.15% (25.75Mi / 53.47Mi), ↓3.41 MiB/s, ↑0.00 MiB/s (0), ETA: 8.722s, {live: 3, queued: 11, dead: 36, known: 50}
2025-07-09T16:51:55.184755Z  INFO rqbit: [0]: 54.47% (29.12Mi / 53.47Mi), ↓3.51 MiB/s, ↑0.00 MiB/s (0), ETA: 7.465s, {live: 3, queued: 2, dead: 45, known: 50}
2025-07-09T16:51:56.185622Z  INFO rqbit: [0]: 61.60% (32.93Mi / 53.47Mi), ↓3.41 MiB/s, ↑0.00 MiB/s (0), ETA: 6.714s, {live: 3, queued: 5, dead: 42, known: 50}
2025-07-09T16:51:57.187465Z  INFO rqbit: [0]: 67.09% (35.87Mi / 53.47Mi), ↓3.42 MiB/s, ↑0.00 MiB/s (0), ETA: 5.686s, {live: 4, queued: 9, dead: 39, known: 52}
2025-07-09T16:51:58.188511Z  INFO rqbit: [0]: 73.87% (39.50Mi / 53.47Mi), ↓3.48 MiB/s, ↑0.00 MiB/s (0), ETA: 4.642s, {live: 4, queued: 6, dead: 42, known: 52}
2025-07-09T16:51:59.190245Z  INFO rqbit: [0]: 79.95% (42.75Mi / 53.47Mi), ↓3.42 MiB/s, ↑0.00 MiB/s (0), ETA: 3.776s, {live: 4, queued: 4, dead: 44, known: 52}
2025-07-09T16:52:00.191458Z  INFO rqbit: [0]: 87.78% (46.93Mi / 53.47Mi), ↓3.48 MiB/s, ↑0.00 MiB/s (0), ETA: 2.578s, {live: 4, queued: 6, dead: 42, known: 52}
2025-07-09T16:52:01.192888Z  INFO rqbit: [0]: 94.16% (50.34Mi / 53.47Mi), ↓3.58 MiB/s, ↑0.00 MiB/s (0), ETA: 1.459s, {live: 4, queued: 3, dead: 45, known: 52}
2025-07-09T16:52:02.194007Z  INFO rqbit: [0]: 99.42% (53.16Mi / 53.47Mi), ↓3.63 MiB/s, ↑0.00 MiB/s (0), ETA: 413ms, {live: 4, queued: 2, dead: 46, known: 52}
2025-07-09T16:52:02.935495Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-09T16:52:02.935546Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-09T16:51:41.876675Z  INFO rqbit: increased open file limit limit=1048576
2025-07-09T16:51:41.930658Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:54616/: error sending request
2025-07-09T16:51:41.930749Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-09T16:51:41.930797Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:42733
2025-07-09T16:51:41.930810Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d09acb2cc54eb0cd6a7696b41
2025-07-09T16:51:41.969429Z  INFO rqbit: starting HTTP API at http://127.0.0.1:54616
2025-07-09T16:51:42.696440Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-09T16:51:42.696471Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-09T16:51:42.697272Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-09T16:51:42.970165Z  INFO rqbit: [0]: 3.62% (1.93Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 19, dead: 5, known: 27}
2025-07-09T16:51:43.972129Z  INFO rqbit: [0]: 99.53% (53.22Mi / 53.47Mi), ↓49.69 MiB/s, ↑0.00 MiB/s (0), ETA: 75ms, {live: 3, queued: 25, dead: 6, known: 34}
2025-07-09T16:51:44.541545Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-09T16:51:44.541782Z  INFO rqbit: All downloads completed, exiting</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 16 packages built:

- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---

Error logs: `aarch64-linux`

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-09T16:51:44.379641Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302de607f656fdbfe752392857ca
2025-07-09T16:51:44.411323Z  INFO rqbit: starting HTTP API at http://127.0.0.1:61707
2025-07-09T16:51:44.779764Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-09T16:51:44.779830Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-09T16:51:44.780230Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-09T16:51:45.412621Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 16, dead: 6, known: 22}
2025-07-09T16:51:46.413287Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 24, dead: 7, known: 32}
2025-07-09T16:51:47.414507Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 10, dead: 21, known: 32}
2025-07-09T16:51:48.415612Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 1, dead: 30, known: 32}
2025-07-09T16:51:49.417313Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 1, dead: 30, known: 32}
2025-07-09T16:51:50.419278Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 1, dead: 29, known: 32}
2025-07-09T16:51:51.420728Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 1, dead: 29, known: 32}
2025-07-09T16:51:52.422011Z  INFO rqbit: [0]: 0.35% (192.00Ki / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 1, dead: 28, known: 32}
2025-07-09T16:51:53.422668Z  INFO rqbit: [0]: 1.17% (640.00Ki / 53.47Mi), ↓0.07 MiB/s, ↑0.00 MiB/s (0), ETA: 740.469s, {live: 4, queued: 15, dead: 30, known: 49}
2025-07-09T16:51:54.423808Z  INFO rqbit: [0]: 1.75% (960.00Ki / 53.47Mi), ↓0.12 MiB/s, ↑0.00 MiB/s (0), ETA: 423.271s, {live: 4, queued: 19, dead: 30, known: 53}
2025-07-09T16:51:55.424278Z  INFO rqbit: [0]: 14.73% (7.87Mi / 53.47Mi), ↓0.20 MiB/s, ↑0.00 MiB/s (0), ETA: 258.912s, {live: 6, queued: 8, dead: 42, known: 56}
2025-07-09T16:51:56.425316Z  INFO rqbit: [0]: 89.48% (47.84Mi / 53.47Mi), ↓4.51 MiB/s, ↑0.00 MiB/s (0), ETA: 6.862s, {live: 7, queued: 9, dead: 41, known: 57}
2025-07-09T16:51:57.427322Z  INFO rqbit: [0]: 99.77% (53.34Mi / 53.47Mi), ↓11.51 MiB/s, ↑0.00 MiB/s (0), ETA: 10ms, {live: 7, queued: 7, dead: 44, known: 58}
2025-07-09T16:51:58.310665Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-09T16:51:58.310713Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-09T16:51:44.368256Z  INFO rqbit: increased open file limit limit=1048576
2025-07-09T16:51:44.419226Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:62950/: error sending request
2025-07-09T16:51:44.419385Z  INFO librqbit::session: Listening on 0.0.0.0:4241 for incoming peer connections
2025-07-09T16:51:44.419425Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:39879
2025-07-09T16:51:44.419434Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d8bb54e0cb76dcf0100ff72ac
2025-07-09T16:51:44.450251Z  INFO rqbit: starting HTTP API at http://127.0.0.1:62950
2025-07-09T16:51:44.832572Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-09T16:51:44.832606Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-09T16:51:44.833041Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-09T16:51:45.451192Z  INFO rqbit: [0]: 68.96% (36.87Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 23, dead: 5, known: 31}
2025-07-09T16:51:45.748143Z  INFO torrent{id=0}:manage_peer{peer="69.61.175.199:5988"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-09T16:51:45.748293Z  INFO rqbit: All downloads completed, exiting</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 35 packages built:

- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash

---

Error logs: `x86_64-darwin`

tests.fetchDebianPatch.libPackage
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-agb4szldqmay from any mirror</pre>

tests.fetchDebianPatch.simple
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-50b1wa5xclzy from any mirror</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-09T16:52:51.018308Z  INFO rqbit: increased open file limit limit=1048576
2025-07-09T16:52:51.020907Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:61837/: error sending request
2025-07-09T16:52:51.021272Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-09T16:52:51.021455Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:51684
2025-07-09T16:52:51.021474Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302db2c586084be57dd064ba298f
2025-07-09T16:52:51.022209Z  INFO rqbit: starting HTTP API at http://127.0.0.1:61837
2025-07-09T16:52:51.259300Z ERROR rqbit: error adding "https://webtorrent.io/torrents/wired-cd.torrent": error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-07-09T16:52:51.260587Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-09T16:52:58.721357Z  INFO rqbit: increased open file limit limit=1048576
2025-07-09T16:52:58.725190Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:51522/: error sending request
2025-07-09T16:52:58.725553Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-09T16:52:58.725721Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:65032
2025-07-09T16:52:58.725742Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d4f8dca921665152193a3f1a8
2025-07-09T16:52:58.726333Z  INFO rqbit: starting HTTP API at http://127.0.0.1:51522
2025-07-09T16:52:59.551677Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-09T16:52:59.551953Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-09T16:52:59.554125Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-09T16:52:59.731401Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 35, dead: 4, known: 41}
2025-07-09T16:53:00.734295Z  INFO rqbit: [0]: 8.30% (4.43Mi / 53.47Mi), ↓2.73 MiB/s, ↑0.00 MiB/s (0), ETA: 18.581s, {live: 2, queued: 37, dead: 7, known: 46}
2025-07-09T16:53:01.735472Z  INFO rqbit: [0]: 60.78% (32.50Mi / 53.47Mi), ↓12.93 MiB/s, ↑0.00 MiB/s (0), ETA: 2.139s, {live: 2, queued: 13, dead: 43, known: 58}
2025-07-09T16:53:02.737179Z  INFO rqbit: [0]: 98.60% (52.72Mi / 53.47Mi), ↓17.59 MiB/s, ↑0.00 MiB/s (0), ETA: 42ms, {live: 2, queued: 7, dead: 49, known: 58}
2025-07-09T16:53:03.197075Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-09T16:53:03.197422Z  INFO rqbit: All downloads completed, exiting</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 35 packages built:

- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash

---

Error logs: `aarch64-darwin`

tests.fetchDebianPatch.libPackage
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-abiaidnn4fcs from any mirror</pre>

tests.fetchDebianPatch.simple
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source-salted-c5q6lm0n94vs from any mirror</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-09T16:52:29.530378Z  INFO rqbit: increased open file limit limit=1048576
2025-07-09T16:52:29.536051Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:51796/: error sending request
2025-07-09T16:52:29.536774Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-09T16:52:29.536963Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:52216
2025-07-09T16:52:29.536979Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d0e6c51fa89dc7fc232c2f739
2025-07-09T16:52:29.537816Z  INFO rqbit: starting HTTP API at http://127.0.0.1:51796
2025-07-09T16:52:29.735829Z ERROR rqbit: error adding "https://webtorrent.io/torrents/wired-cd.torrent": error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-07-09T16:52:30.122527Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-09T16:52:33.135453Z  INFO rqbit: increased open file limit limit=1048576
2025-07-09T16:52:33.136450Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:59448/: error sending request
2025-07-09T16:52:33.136661Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-09T16:52:33.136798Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:52575
2025-07-09T16:52:33.136814Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d7b3fa3055914903fb978a78b
2025-07-09T16:52:33.137244Z  INFO rqbit: starting HTTP API at http://127.0.0.1:59448
2025-07-09T16:52:33.666505Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-09T16:52:33.666601Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-09T16:52:33.666981Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-09T16:52:34.137963Z  INFO rqbit: [0]: 66.74% (35.68Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 27, dead: 5, known: 35}
2025-07-09T16:52:34.445984Z  INFO torrent{id=0}:manage_peer{peer="184.23.245.191:54553"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-09T16:52:34.446029Z  INFO rqbit: All downloads completed, exiting</pre>
