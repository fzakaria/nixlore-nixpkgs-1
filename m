From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: unpin FFmpeg 4
Date: Wed, 21 Aug 2024 00:05:16 +0000
Message-ID: <336201.c2299964945@nixpkgs.nixlore.dev>
In-Reply-To: <336201@nixpkgs.nixlore.dev>
References: <336201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336201#issuecomment-2299964945
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look for `libavcodec` etc. when configuring, and build files like `cores/libretro-ffmpeg/ffmpeg_core.c`, so this seems fine. I guess we might want to split it out in future, though?
