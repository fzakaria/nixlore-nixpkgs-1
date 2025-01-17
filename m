From: "daniel-naegele" <daniel-naegele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Fri, 17 Jan 2025 02:35:05 +0000
Message-ID: <373785.c2597309987@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2597309987
X-GitHub-Login: daniel-naegele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the linking now works, the DHU can still not launch but with a different error. I hadn't time to properly  investigate, but I will do so tomorrow.

Error message:
```
Android Auto - Desktop Head Unit
  Build: 2022-12-15-495552137
  Version: 2.1-linux

ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:878:(find_matching_chmap) Found no matching channel map
[W]: No configuration specified - using default values.
[E]: Could not load configuration from '~/.android/headunit.ini'.
BoringSSL is the SSL implementation used in the receiver-lib.
[E]: SDL_CreateWindowRenderer failed: Couldn't find matching render driver
[E]: Failed to initialize SdlApp
```
