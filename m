From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Sun, 01 Sep 2024 02:42:44 +0000
Message-ID: <337855.c2323135338@nixpkgs.nixlore.dev>
In-Reply-To: <337855@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#issuecomment-2323135338
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s paying dividends! Tracked down a `gst-libav` bump that I’ll push to this PR when the final PyAV release is out, and opened https://github.com/NixOS/nixpkgs/pull/338702 and https://github.com/NixOS/nixpkgs/pull/338715. ~~Unfortunately the next `staging` cycle is also the Python 3.13 one, so there’s a lot of other random breakage that isn’t directly because of FFmpeg :)~~ (not true, I was just building Python 3.13 packages!)
