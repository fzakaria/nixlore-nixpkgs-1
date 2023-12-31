From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screen-recorder: unstable-2023-07-10 -> 6.0.6
Date: Sun, 31 Dec 2023 16:52:41 +0000
Message-ID: <275785.c1872993296@nixpkgs.nixlore.dev>
In-Reply-To: <275785@nixpkgs.nixlore.dev>
References: <275785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275785#issuecomment-1872993296
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have the issue:
```
/nix/store/xkrglrvv4xhv505jbp195b0lclck02lm-ffmpeg-full-6.0-lib/lib/libavcodec.so: undefined symbol: avcodec_get_context_defaults3 Segmentation fault (core dumped)
```
Also can you add a comment in the derivation about the issue you fix by using ffmpeg-full?
