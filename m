From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ffmpeg_5: drop
Date: Fri, 12 Jul 2024 18:29:10 +0000
Message-ID: <326618.c2226152465@nixpkgs.nixlore.dev>
In-Reply-To: <326618@nixpkgs.nixlore.dev>
References: <326618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326618#issuecomment-2226152465
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the very quick reply! I had someone try running `parsecd` with both `ffmpeg_6` and `ffmpeg_7` and they said it seemed to start and run fine. Do the problems only show up when starting an actual stream, or are we lucking out somehow? If it’s not viable to bump it, would it be acceptable to pin Parsec to `ffmpeg_4` for now? From grepping the binary it looked like it should be fine with a version that low.
