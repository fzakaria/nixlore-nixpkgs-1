From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Fri, 02 Aug 2024 22:37:04 +0000
Message-ID: <331795.c2266221587@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2266221587
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not so good an idea, apparently:

```
chromaprint> -- Building without audio conversion support, please install FFmpeg with libswresample
…
chromaprint> CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
chromaprint> Please set them or make sure they are set and tested correctly in the CMake files:
chromaprint> FFMPEG_LIBAVCODEC_INCLUDE_DIRS
```

I guess it prefers the Apple thing for FFT but still wants FFmpeg for other things.
