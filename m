From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 24.5.0 -> 25.6.0
Date: Mon, 09 Jun 2025 09:15:01 +0000
Message-ID: <415020.r2909455333@nixpkgs.nixlore.dev>
In-Reply-To: <415020@nixpkgs.nixlore.dev>
References: <415020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415020#pullrequestreview-2909455333
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/3e3afe5174c561dee0df6f2c2b2236990146329f/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x64_64-linux`
- [x] executables tested on `x64_64-linux`
- [x] any change of upstream are verified
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/3e3afe5174c561dee0df6f2c2b2236990146329f), in NixOS 25.05 with X11/Plasma/Pulseaudio, using `/run/current-system/sw/bin/mpv` per smplayer settings:

- [x] plays youtube video via command line, with video and audio
- [x] plays mpeg2 video on disk via command line, with video and audio
- [x] changing playback speed works
- [x] `$out/bin/simple_web_server` does what its name says (I don't know what this is good for...)

##### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415020`

---
###### `x86_64-linux`

  :white_check_mark: 1 package built:

- smplayer

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
