From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop.tg_owt: 0-unstable-2024-08-04 -> 0-unstable-2024-10-28
Date: Sun, 03 Nov 2024 13:19:36 +0000
Message-ID: <353220.c2453425799@nixpkgs.nixlore.dev>
In-Reply-To: <353220@nixpkgs.nixlore.dev>
References: <353220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353220#issuecomment-2453425799
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why?

Upstream tests only with ffmpeg 6.1.1 and 5.7.x has lots of new ffmpeg code not ported to ffmpeg 7. And no one interested in ffmpeg 7 support made a PR yet.
