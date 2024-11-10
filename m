From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 21:14:41 +0000
Message-ID: <354936.c2466920426@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466920426
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to test this on my instance of Jellyfin (w/ Intel iGPU).

If you happen to have an iGPU generation that is supported in VPL only via MFX, please tell us whether this works so that we can make the regular ffmpeg use VPL instead of MFX too. (Ideally test it there too if you can.)

> Ideally, I'd like to upgrade to 24.11 for Jellyfin 10.10.0 first (since jellyfin-ffmpeg v7+ requires it)

Sure.

> but if we'd like to merge this soon, I can pull in Jellyfin from unstable.

No rush, I'd actually prefer to merge this after branch-off as this could be breaking. You'd be able to test this with a cherry-pick to 24.11 though as we wouldn't have diverged very much yet soon after release.
