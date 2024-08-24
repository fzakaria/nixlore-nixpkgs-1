From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Sat, 24 Aug 2024 19:28:44 +0000
Message-ID: <336401.c2308509231@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#issuecomment-2308509231
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now just pending on the `libresample` upstream cutting a release with my merged Meson build system patch and hopefully the other PR to fix the tests, and figuring out what to do about `tvheadend`.

If I don’t hear back from the `libresample` upstream within the next couple of days, I’ll rebase my PR on top of the Git HEAD and keep the patch to fix the tests, and I can come back and bump it whenever there’s a proper tag. Similarly, if there’s no response to https://github.com/NixOS/nixpkgs/pull/332259#issuecomment-2305196447 I’ll merge https://github.com/NixOS/nixpkgs/pull/336395. Then this will be ready and I can make the FFmpeg 7 switch happen.
