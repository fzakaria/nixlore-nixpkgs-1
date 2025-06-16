From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable v4l2 video decoder for hardware acceleratation on aarch64
Date: Mon, 16 Jun 2025 16:11:30 +0000
Message-ID: <380546.c2977233831@nixpkgs.nixlore.dev>
In-Reply-To: <380546@nixpkgs.nixlore.dev>
References: <380546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380546#issuecomment-2977233831
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still capable of decoding av1/h264 video on my rk3588 board. Extra flag `--enable-features=AcceleratedVideoDecoder,AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL` is needed to enable the video decode hardware acceleration.

Awesome, thanks for testing and reporting back!

> Should i mention this flag somewhere in doc/comments or make this flag default on aarch64-linux platform.

You could extend https://wiki.nixos.org/wiki/Chromium#Accelerated_video_playback and mention it there, if you want :)
