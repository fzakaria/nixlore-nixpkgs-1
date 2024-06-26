From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libavutil
Date: Wed, 26 Jun 2024 23:59:30 +0000
Message-ID: <322768.c2192812214@nixpkgs.nixlore.dev>
In-Reply-To: <322768@nixpkgs.nixlore.dev>
References: <322768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322768#issuecomment-2192812214
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libavutil` seems to already be in `ffmpeg.dev` if I'm not mistaken.

```
> nix-shell -p ffmpeg.dev
> ls /nix/store/wcki8li0sdcx3gks1n44fjp1qqy1nm1s-ffmpeg-6.1.1-dev/include/
libavcodec  libavdevice  libavfilter  libavformat  libavutil  libpostproc  libswresample  libswscale
```
