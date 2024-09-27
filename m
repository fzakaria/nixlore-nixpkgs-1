From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Fri, 27 Sep 2024 23:13:57 +0000
Message-ID: <308097.c2380263621@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2380263621
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. updated my flake to include cuda support since it got fixed a few days ago.. gave ALVR with NVENC encoding and it still breaks on 20.11.0! Same error as before too 😬 . But what's odd is that I can run their [ffmepg tests](https://github.com/alvr-org/ALVR/wiki/FFmpeg-Hardware-Encoding-Testing#nvidia-gpu) for `Nvenc HEVC (h265) hardware encoding` and `Nvenc AVC (h264) hardware encoding`
