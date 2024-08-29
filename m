From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Thu, 29 Aug 2024 16:11:36 +0000
Message-ID: <336401.c2318259854@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#issuecomment-2318259854
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another bit of colour I should add is that many of the packages could easily have been bumped from FFmpeg 4 to FFmpeg 6 with just an unpinning and perhaps an update – part of why this was so much effort is that I tried to get things on the newer FFmpeg 7 if possible to smooth over the upcoming default version migration rather than turning 6 into the new 4. So since depending on FFmpeg 6 for a new package is reasonable (if perhaps suboptimal), even a large portion of the packages that required some active work on my part would have been able to be added without any issues or patching.
