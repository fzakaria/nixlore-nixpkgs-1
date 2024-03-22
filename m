From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-full-5.1.2 and handbrake-1.6.1
Date: Fri, 22 Mar 2024 22:48:26 +0000
Message-ID: <298079.c2016046784@nixpkgs.nixlore.dev>
In-Reply-To: <298079@nixpkgs.nixlore.dev>
References: <298079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298079#issuecomment-2016046784
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is caused by a bug in [`libavcodec/x86/mathops.h`][1], which has been fixed upstream.

upgrading ffmpeg_5 to 5.1.4 should fix this

[1]: https://github.com/FFmpeg/FFmpeg/blame/n5.1.4/libavcodec/x86/mathops.h
