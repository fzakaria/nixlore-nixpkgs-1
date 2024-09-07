From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Sat, 07 Sep 2024 12:52:01 +0000
Message-ID: <337855.c2335177977@nixpkgs.nixlore.dev>
In-Reply-To: <337855@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#issuecomment-2335177977
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure; the AArch64 builder kept restarting on me when I was trying to kick off more builds, so I think it’s probably best to leave most of the triage to the `staging-next` job. Could we get https://github.com/NixOS/nixpkgs/pull/338715 reviewed/merged first, as it’s the remaining known regression from the builds I already ran, and I’d like to include it in the mass unpinning commit when I rebase this?
