From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-scrobbler: 0.5.3 -> 0.5.5
Date: Sun, 29 Dec 2024 14:24:02 +0000
Message-ID: <368953.r2524956915@nixpkgs.nixlore.dev>
In-Reply-To: <368953@nixpkgs.nixlore.dev>
References: <368953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368953#pullrequestreview-2524956915
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
./result/bin/mpris-scrobbler -vv                                                                                                                                               
DEBUG   main::loading_config: ok
DEBUG   main::loading_credentials: ok
DEBUG   changed::volume:              yes
DEBUG   changed::position:            yes
DEBUG   changed::playback_status:     yes
DEBUG   changed::track:               yes
DEBUG   events::add_event:now_playing[Spotify] in 0.00s, elapsed 113.68s
DEBUG   events::add_event:queue[Spotify] in 1.00s
INFO    scrobbler::now_playing[Spotify]: Disease//Beartooth//Disease
DEBUG   events::add_event:now_playing[Spotify] in 65.00s, elapsed 113.68s
INFO    scrobbler::scrobble:(   0) Disease//Beartooth//Disease
DEBUG   events::new_queue_length: 0
INFO     api::submitted_to[libre.fm]: ok
INFO     api::submitted_to[libre.fm]: ok
DEBUG   changed::volume:               no
DEBUG   changed::position:             no
DEBUG   changed::playback_status:     yes
DEBUG   changed::track:               yes
```
- [x] binaries work in so far that a track by spotify is detected and scrobbled to libre-FM.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
