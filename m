From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Mon, 05 Feb 2024 07:32:03 +0000
Message-ID: <283527.c1926377452@nixpkgs.nixlore.dev>
In-Reply-To: <283527@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#issuecomment-1926377452
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can we test this?

I mean... I built (rebased on master) `ffmpeg_4-headless`, `ffmpeg_5-headless`, and `ffmpeg_6-headless`. `ffmpeg -filters` all showed `drawtext` on all of them.

I don't have the resources to do a full world rebuild on staging, so that's probably the best I can do.
