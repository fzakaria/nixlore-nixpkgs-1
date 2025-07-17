From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: pass --checkout when fetching submodules
Date: Thu, 17 Jul 2025 13:53:45 +0000
Message-ID: <286228.c3084172377@nixpkgs.nixlore.dev>
In-Reply-To: <286228@nixpkgs.nixlore.dev>
References: <286228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286228#issuecomment-3084172377
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 286228`
Commit: `5cd869caa4ea1bf1bde71731ecc96b24e1bdcc2d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- tests.fetchgit.dumb-http-signed-tag
- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit
- tests.fetchurl.header

  :white_check_mark: 61 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mlv-app
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- prowlarr
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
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
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `x86_64-linux`

tests.fetchgit.dumb-http-signed-tag
<pre>exporting https://git.scottworley.com/pub/git/pinch (rev v3.0.14) into /nix/store/avnp1nyidk0w6xjhm4qfr9s6vz4r9sax-dumb-http-signed-tag-source-salted-rm63lbn6h39p
Initialized empty Git repository in /nix/store/avnp1nyidk0w6xjhm4qfr9s6vz4r9sax-dumb-http-signed-tag-source-salted-rm63lbn6h39p/.git/
fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
Unable to checkout refs/tags/v3.0.14 from https://git.scottworley.com/pub/git/pinch.</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-17T13:45:48.507511Z  INFO librqbit::session: Listening on 0.0.0.0:4241 for incoming peer connections
2025-07-17T13:45:48.507549Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:51472
2025-07-17T13:45:48.507559Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d96769485ff08a3800dde6733
2025-07-17T13:45:48.557025Z  INFO rqbit: starting HTTP API at http://127.0.0.1:61231
2025-07-17T13:45:48.735198Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-17T13:45:48.735646Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-17T13:45:48.735679Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-17T13:45:49.558164Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 18, dead: 11, known: 29}
2025-07-17T13:45:50.559562Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 18, dead: 11, known: 29}
2025-07-17T13:45:51.560503Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 0, dead: 29, known: 29}
2025-07-17T13:45:52.561224Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 7, dead: 29, known: 36}
2025-07-17T13:45:53.562647Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 0, queued: 6, dead: 31, known: 37}
2025-07-17T13:45:54.563027Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 7, dead: 38, known: 46}
2025-07-17T13:45:55.564273Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 7, dead: 38, known: 46}
2025-07-17T13:45:56.565114Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 2, dead: 43, known: 47}
2025-07-17T13:45:57.566621Z  INFO rqbit: [0]: 14.61% (7.81Mi / 53.47Mi), ↓0.01 MiB/s, ↑0.00 MiB/s (0), ETA: 8570.362s, {live: 3, queued: 4, dead: 40, known: 47}
2025-07-17T13:45:58.568982Z  INFO rqbit: [0]: 56.69% (30.31Mi / 53.47Mi), ↓2.44 MiB/s, ↑0.00 MiB/s (0), ETA: 16.925s, {live: 3, queued: 6, dead: 38, known: 47}
2025-07-17T13:45:59.570493Z  INFO rqbit: [0]: 98.60% (52.72Mi / 53.47Mi), ↓6.84 MiB/s, ↑0.00 MiB/s (0), ETA: 2.81s, {live: 3, queued: 4, dead: 40, known: 47}
2025-07-17T13:45:59.844229Z  INFO torrent{id=0}:manage_peer{peer="212.32.48.136:56462"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-17T13:45:59.844288Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-17T13:45:48.277340Z  INFO rqbit: increased open file limit limit=1048576
2025-07-17T13:45:48.327830Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:61528/: error sending request
2025-07-17T13:45:48.327945Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-17T13:45:48.327976Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:60027
2025-07-17T13:45:48.327984Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d0b360700df6cbfaef0431cbc
2025-07-17T13:45:48.361600Z  INFO rqbit: starting HTTP API at http://127.0.0.1:61528
2025-07-17T13:45:48.762902Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-17T13:45:48.765978Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-17T13:45:48.766591Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-17T13:45:49.362105Z  INFO rqbit: [0]: 2.22% (1.18Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 20, dead: 5, known: 28}
2025-07-17T13:45:50.363065Z  INFO rqbit: [0]: 57.27% (30.62Mi / 53.47Mi), ↓7.68 MiB/s, ↑0.00 MiB/s (0), ETA: 5.974s, {live: 5, queued: 17, dead: 7, known: 29}
2025-07-17T13:45:51.363968Z  INFO rqbit: [0]: 99.77% (53.34Mi / 53.47Mi), ↓26.15 MiB/s, ↑0.00 MiB/s (0), ETA: 46ms, {live: 6, queued: 2, dead: 24, known: 32}
2025-07-17T13:45:51.410235Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-17T13:45:51.410623Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchurl.header
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
error: cannot download source-salted-i2baibw72pq2 from any mirror</pre>
