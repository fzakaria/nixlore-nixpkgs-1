From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 01 Jan 2024 16:36:47 +0000
Message-ID: <278050.c1873393315@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1873393315
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Stable release announcement](https://forums.sonarr.tv/t/sonarr-v4-released/33089).

Some points of note:

> ffprobe has replaced MediaInfo - no more crashes from failed media scans

We probably need to add `ffmpeg` to sonarr's `PATH`?

> Due to multiple database migrations we’ve seen that some corrupt databases that were doing OK in v3 have broken in v4.

We probably need to at least note the possible breakage in the 24.05 release notes.
