From: "mokurin000" <mokurin000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waylyrics: unstable-2023-05-14 -> 0.2.4
Date: Sat, 17 Feb 2024 16:37:59 +0000
Message-ID: <287475.c1950251766@nixpkgs.nixlore.dev>
In-Reply-To: <287475@nixpkgs.nixlore.dev>
References: <287475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287475#issuecomment-1950251766
X-GitHub-Login: mokurin000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2024-02-11T14:29:22.344335Z ERROR waylyrics::sync::interop::mpris::sync_task: kind="cannot get playback position"

seems you're using a player without MPRIS2 `Position()` support

If all goes well you should see the Unsupported Player tip on lyric labels

IIRC firefox does not support Position/Seek unless you had installed any extension (Plasma Integration, etc) for MPRIS support,
