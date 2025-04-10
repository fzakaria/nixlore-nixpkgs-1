From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Thu, 10 Apr 2025 19:03:34 +0000
Message-ID: <304751.c2794878463@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2794878463
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mynery I'm glad to hear that process still works. I could  build it into an update script. I've already done the testing to determine what I need.

I'm wondering if it makes more sense for the codecs to be a top-level package (since they actually come from the chromium codecs). Then it could easily have its own update script and simplify the vivaldi directory.
