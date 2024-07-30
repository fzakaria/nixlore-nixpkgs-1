From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: vapoursynth support
Date: Tue, 30 Jul 2024 05:16:45 +0000
Message-ID: <330994.c2257484161@nixpkgs.nixlore.dev>
In-Reply-To: <330994@nixpkgs.nixlore.dev>
References: <330994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330994#issuecomment-2257484161
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What segfault are you referring to? Can't repro. I do get a _crash_ when encoding a test video, but that happens with or without your PR.

Sorry, Segfault only happens after I changed the input `python3Packages.vapoursynth` to `vapoursynth` in order to override vapoursynth with `vapoursynth.withPlugins`. I overlooked testing before that change. If there is a better way to include vapoursynth plugins with Av1an, please advise.
