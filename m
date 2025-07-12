From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spotifyaio: 0.8.11 -> 1.0.0
Date: Sat, 12 Jul 2025 15:44:09 +0000
Message-ID: <383338.c3065710020@nixpkgs.nixlore.dev>
In-Reply-To: <383338@nixpkgs.nixlore.dev>
References: <383338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383338#issuecomment-3065710020
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383338`
Commit: `82e370b7d7a71ab271b67abb4105ab8116f50549`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.spotify

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.sonos
- python312Packages.spotifyaio
- python312Packages.spotifyaio.dist
- python313Packages.spotifyaio
- python313Packages.spotifyaio.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- home-assistant-component-tests.sonos
- home-assistant-component-tests.spotify

  :white_check_mark: 4 packages built:

- python312Packages.spotifyaio
- python312Packages.spotifyaio.dist
- python313Packages.spotifyaio
- python313Packages.spotifyaio.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.spotifyaio
- python312Packages.spotifyaio.dist
- python313Packages.spotifyaio
- python313Packages.spotifyaio.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.spotifyaio
- python312Packages.spotifyaio.dist
- python313Packages.spotifyaio
- python313Packages.spotifyaio.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.spotify
<pre>ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://artist-spotify:artist:74Yus6IHfa3tWZzXXAYtS2-called_with0] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://playlist-spotify:playlist:74Yus6IHfa3tWZzXXAYtS2-called_with1] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://album-spotify:album:74Yus6IHfa3tWZzXXAYtS2-called_with2] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://show-spotify:show:74Yus6IHfa3tWZzXXAYtS2-called_with3] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[music-spotify:track:3oRoMXsP2NRzm51lldj1RO-called_with4] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://track-spotify:track:3oRoMXsP2NRzm51lldj1RO-called_with5] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://episode-spotify:episode:3oRoMXsP2NRzm51lldj1RO-called_with6] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_add_unsupported_media_to_queue - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_unsupported_media - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_select_source - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_source_devices - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_paused_playback - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_fallback_show_image - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_no_episode_images - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_no_album_images - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_normal_polling_interval - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_smart_polling_interval - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_smart_polling_interval_handles_errors - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_smart_polling_interval_handles_paused - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
======================== 1 passed, 67 errors in 11.29s =========================</pre>

---

Error logs: `aarch64-linux`

home-assistant-component-tests.sonos
<pre>2025-07-12 15:31:06.085 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new number.sonos entity: number.zone_a_bass
2025-07-12 15:31:06.086 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new number.sonos entity: number.zone_a_balance
2025-07-12 15:31:06.086 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new number.sonos entity: number.zone_a_treble
2025-07-12 15:31:06.087 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new number.sonos entity: number.zone_a_sub_gain
2025-07-12 15:31:06.087 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new number.sonos entity: number.zone_a_surround_level
2025-07-12 15:31:06.088 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new number.sonos entity: number.zone_a_music_surround_level
2025-07-12 15:31:06.088 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_touch_controls
2025-07-12 15:31:06.088 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_crossfade
2025-07-12 15:31:06.089 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_loudness
2025-07-12 15:31:06.089 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_surround_music_full_volume
2025-07-12 15:31:06.090 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_night_sound
2025-07-12 15:31:06.090 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_speech_enhancement
2025-07-12 15:31:06.090 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_subwoofer_enabled
2025-07-12 15:31:06.091 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_surround_enabled
2025-07-12 15:31:06.091 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new switch.sonos entity: switch.zone_a_status_light
--------------------------- snapshot report summary ----------------------------
13 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/sonos/test_speaker.py::test_zgs_event_group_speakers - AssertionError: assert [None] == ['media_player.living_room']
======================== 1 failed, 113 passed in 13.89s ========================</pre>

home-assistant-component-tests.spotify
<pre>ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://artist-spotify:artist:74Yus6IHfa3tWZzXXAYtS2-called_with0] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://playlist-spotify:playlist:74Yus6IHfa3tWZzXXAYtS2-called_with1] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://album-spotify:album:74Yus6IHfa3tWZzXXAYtS2-called_with2] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://show-spotify:show:74Yus6IHfa3tWZzXXAYtS2-called_with3] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[music-spotify:track:3oRoMXsP2NRzm51lldj1RO-called_with4] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://track-spotify:track:3oRoMXsP2NRzm51lldj1RO-called_with5] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_media[spotify://episode-spotify:episode:3oRoMXsP2NRzm51lldj1RO-called_with6] - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_add_unsupported_media_to_queue - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_play_unsupported_media - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_select_source - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_source_devices - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_paused_playback - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_fallback_show_image - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_no_episode_images - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_no_album_images - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_normal_polling_interval - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_smart_polling_interval - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_smart_polling_interval_handles_errors - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
ERROR tests/components/spotify/test_media_player.py::test_smart_polling_interval_handles_paused - mashumaro.exceptions.InvalidFieldValue: Field "artists" of type list[Artist...
======================== 1 passed, 67 errors in 13.61s =========================</pre>
