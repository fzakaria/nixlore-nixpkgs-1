From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: palemoon-bin: ffmpeg linker doesnt pick on the current package dynamic libs
Date: Thu, 10 Apr 2025 15:23:38 +0000
Message-ID: <397327.c2794224497@nixpkgs.nixlore.dev>
In-Reply-To: <397327@nixpkgs.nixlore.dev>
References: <397327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397327#issuecomment-2794224497
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the link, since it seemed to go to pirated content. In the future, please try to find links that are less legally troubling (i.e. often there are online sample videos to test certain codecs, those should be fine to link to).

My x86_64 machine is currently borked, and upstream doesn't have an aarch64-linux build, so I'm unable to check anything about this on my own for awhile.

Support for ffmpeg 7 and libavcodec 61 is tracked upstream at: https://repo.palemoon.org/MoonchildProductions/UXP/issues/2523

I've added the `ffmpeg_6` pin to https://github.com/NixOS/nixpkgs/pull/397417.
