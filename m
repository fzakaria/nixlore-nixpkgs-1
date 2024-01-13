From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seq66: fix build against `gcc-13`
Date: Sat, 13 Jan 2024 22:27:45 +0000
Message-ID: <280768.c1890783563@nixpkgs.nixlore.dev>
In-Reply-To: <280768@nixpkgs.nixlore.dev>
References: <280768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280768#issuecomment-1890783563
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to run successfully against `pipewire` for me:

```
nix run github:NixOS/nixpkgs/pull/280768/head#seq66
[Reading rc configuration /home/slyfox/.config/seq66/qseq66.rc]
[Reading MIDI control file /home/slyfox/.config/seq66/qseq66.ctrl]
[32 loop-control lines]
[32 mute-group-control lines]
[50 automation-control lines]
[Reading mute group file /home/slyfox/.config/seq66/qseq66.mutes]
[Filter-by-channel off]
[Reading user configuration /home/slyfox/.config/seq66/qseq66.usr]
[Non-I/O port 'PipeWire-System']
[Non-I/O port 'PipeWire-RT-Event']
[Initialized, running without JACK sync]
3 rtmidi ports created:
Input ports (2):
  [0] 0:1 system:announce (system)
  [1] 14:0 Midi Through:Midi Through Port-0
Output ports (1):
  [0] 14:0 Midi Through:Midi Through Port-0
```
