From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-scrobbler: 0.5.6 -> 0.5.7
Date: Fri, 13 Jun 2025 13:00:24 +0000
Message-ID: <416428.r2924726926@nixpkgs.nixlore.dev>
In-Reply-To: <416428@nixpkgs.nixlore.dev>
References: <416428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416428#pullrequestreview-2924726926
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
DEBUG   main::loading_config: ok
DEBUG   main::loading_credentials: ok
DEBUG   events::add_event:now_playing[Spotify] in 0.00s, elapsed 85.86s
DEBUG   events::add_event:queue[Spotify] in 29.00s
DEBUG     scrobble::title: Carry the Weight
DEBUG     scrobble::artist: We Came As Romans
DEBUG     scrobble::album: Carry the Weight / From the First Note
DEBUG     scrobble::length: 0
DEBUG     scrobble::position: 85.86
DEBUG     scrobble::scrobbled: no
DEBUG     scrobble::track_number: 1
DEBUG     scrobble::start_time: 2025-06-13 14:58:01
DEBUG     scrobble::play_time[86.000]: 85.856
INFO    scrobbler::now_playing[Spotify]: Carry the Weight//We Came As Romans//Carry the Weight / From the First Note
DEBUG   events::add_event:now_playing[Spotify] in 65.00s, elapsed 85.86s
INFO     api::submitted_to[listenbrainz.org]: ok
INFO     api::submitted_to[libre.fm]: ok
^CINFO    main::signal_received: SIGINT
```
- [x] binaries work in so far that scrobbling is started.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
