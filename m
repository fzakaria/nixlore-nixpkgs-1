From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32: 0-unstable-2025-04-11 -> 0-unstable-2025-07-04
Date: Sat, 05 Jul 2025 17:53:45 +0000
Message-ID: <422743.r2990405092@nixpkgs.nixlore.dev>
In-Reply-To: <422743@nixpkgs.nixlore.dev>
References: <422743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422743#pullrequestreview-2990405092
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Playing as expected.
```
┌───────────────────>
│keenan in .cache/nixpkgs-review/pr-422743 via ❄️  impure (review-shell)
❄️ bsh ›
└─>eduke32 -j /home/keenan/Games/duke/duke-3d/atomic-edition -setup
 runtime  src|
 0.0040s INFO| Using directory /home/keenan/.cache/nixpkgs-review/pr-422743/
 0.0040s INFO| Using directory /home/keenan/.config/eduke32/
 0.0040s INFO| Started at 2025-07-05 12:49:32.894
 0.0040s INFO| EDuke32 r10623-388752735
 0.0040s INFO| Built Jan  1 1980 00:00:00, GCC 14.3.0, 64-bit
 0.0041s INFO| Using directory /home/keenan/.config/eduke32/
 0.0041s INFO| Application parameters: -j /home/keenan/Games/duke/duke-3d/atomic-edition -setup
 0.0041s INFO| Using directory /home/keenan/Games/duke/duke-3d/atomic-edition/
 0.0122s INFO| CPU: AMD Ryzen 9 7950X3D 16-Core Processor
 0.0122s INFO| Initializing SDL 2.32.56 (SDL-2.32.56-no-vcs)
 0.1351s INFO| Using 'wayland' video driver.
 0.1351s  GFX| Detecting video modes for display 0 (GBT AORUS FO27Q3)...
 0.1351s INFO| Searching for game data...
 0.1354s INFO| Using DUKE3D.GRP as main data file.
 0.1363s  CON| Compiling: GAME.CON (151190 bytes)
 0.1378s  CON| Including: DEFS.CON (35992 bytes)
 0.1382s  CON| Including: USER.CON (45482 bytes)
 0.1384s WARN| USER.CON:844: overwriting existing definition for sound #261 (hydro43.voc)
 0.1384s WARN| USER.CON:873: overwriting existing definition for sound #323 (aisle402.voc)
 0.1391s  CON| GAME.CON: In actor 'ORGANTIC':
 0.1391s WARN| GAME.CON:3967: found 'else' with no 'if'
 0.1394s  CON| GAME.CON: In state 'pigshootenemystate':
 0.1394s WARN| GAME.CON:5890: found 'else' with no 'if'
 0.1398s WARN| Found 4 warning(s), 0 error(s).
 0.1410s  CON| Compiled 145216 bytes in 5ms
 0.1699s INFO| Initialized 256.0M cache
 0.2161s INFO| Loaded DUKE.RTS
 0.2161s INFO| Initializing console...
 0.6001s INPT| No game controllers found.
 0.6002s INFO| Executing settings.cfg
 0.6003s  GFX| Setting video mode 2560x1440 (32-bpp fullscreen).
 0.6043s  GFX| OpenGL driver: AMD Radeon RX 7900 XTX (radeonsi, navi31, LLVM 19.1.7, DRM 3.63, 6.15.4-cachyos) 4.6 (Compatibility Profile) Mesa 25.2.0-devel
 0.6043s  GFX| OpenGL context: version 4.6
 0.6043s  GFX| Refresh rate: 360.00Hz.
 0.6244s INFO| Opened texturecache as cache file.
 0.6245s INFO| Mapped 25631755 byte texcache
 0.6246s  ASS| Initializing Apogee Sound System
 0.6745s  ASS| Using SDL PIPEWIRE driver on Browser
 0.6745s  ASS| Initialized sound at 48.0 KHz stereo with 64 voices
 0.6746s  ASS| Initializing MIDI driver: ALSA
 4.7055s INFO| Cache time: 9ms.
 4.7370s INFO| E1L1: HOLLYWOOD HOLOCAUST
 5.7689s INFO| AMMO FOR PISTOL!
 9.9356s INFO| LARGE MEDKIT: +30
13.3023s INFO| A SECRET PLACE!
14.3690s INFO| RPG!
17.4023s INFO| A SECRET PLACE!
17.5357s INFO| AMMO FOR RPG!
19.6024s INFO| A SECRET PLACE!
19.6690s INFO| STEROIDS
20.2024s INFO| AMMO FOR PISTOL!
23.2691s INFO| ATOMIC HEALTH!
32.7025s INFO| AMMO FOR PISTOL!
37.4026s INFO| AMMO FOR PISTOL!
39.0966s INFO| Wrote eduke32.cfg
39.0967s INFO| Wrote settings.cfg
```
## `nixpkgs-review` result for [#422743](https://github.com/NixOS/nixpkgs/pull/422743)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422743`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16090570097

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eduke32

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eduke32

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eduke32

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eduke32

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
