From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Wed, 04 Sep 2024 05:52:06 +0000
Message-ID: <337855.c2327976920@nixpkgs.nixlore.dev>
In-Reply-To: <337855@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#issuecomment-2327976920
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final PyAV release came out, and I verified that it still builds on `aarch64-linux`. https://github.com/NixOS/nixpkgs/pull/338715 and https://github.com/NixOS/nixpkgs/pull/339357 are relevant PRs awaiting review and merge. I will probably try to make some more builds happen to catch regressions early before the next `staging` cycle starts in the next few weeks but this should be ready to merge now.
