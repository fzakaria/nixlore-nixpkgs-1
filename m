From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: disable xev{e,d} when under 7.1
Date: Sat, 02 Nov 2024 20:02:32 +0000
Message-ID: <353198.c2453112475@nixpkgs.nixlore.dev>
In-Reply-To: <353198@nixpkgs.nixlore.dev>
References: <353198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353198#issuecomment-2453112475
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’ve been discouraging people from using it: https://github.com/NixOS/nixpkgs/issues/271863. I think some subset of CUDA stuff is the main thing some people want that isn’t in our main FFmpeg. I would be surprised if Handbrake relies on `-full` functionality, and if it does it’s perhaps something we should consider moving into the main variant.
