From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 29 Jul 2024 00:43:22 +0000
Message-ID: <324127.c2254741574@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2254741574
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the correct place to ask, but I tried the Immich module from this PR (on commit 7290604) and it's not working on my server (however it does run on my main computer). I also tried running the official docker images and those worked, so I presume the issue is with the nix package.

I set IMMICH_LOG_LEVEL to verbose, but still the log only shows this which is not enough information for me to gain any insight:
  `journalctl -b -u immich-server`
```
Started Immich backend server (Self-hosted photo and video backup solution).
immich-server.service: Main process exited, code=dumped, status=4/ILL
immich-server.service: Failed with result 'core-dump'.
immich-server.service: Consumed 27.786s CPU time, no IP traffic.
immich-server.service: Scheduled restart job, restart counter is at 1.
Started Immich backend server (Self-hosted photo and video backup solution).
immich-server.service: Main process exited, code=dumped, status=4/ILL
immich-server.service: Failed with result 'core-dump'.
immich-server.service: Consumed 19.285s CPU time, no IP traffic.
immich-server.service: Scheduled restart job, restart counter is at 2.
Started Immich backend server (Self-hosted photo and video backup solution).
immich-server.service: Main process exited, code=dumped, status=4/ILL
immich-server.service: Failed with result 'core-dump'.
immich-server.service: Consumed 18.356s CPU time, no IP traffic.
immich-server.service: Scheduled restart job, restart counter is at 3.
Started Immich backend server (Self-hosted photo and video backup solution).
immich-server.service: Main process exited, code=dumped, status=4/ILL
immich-server.service: Failed with result 'core-dump'.
immich-server.service: Consumed 18.251s CPU time, no IP traffic.
```
