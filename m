From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-03-27 -> 0-unstable-2025-05-07
Date: Sat, 03 May 2025 14:52:09 +0000
Message-ID: <403413.c2848659945@nixpkgs.nixlore.dev>
In-Reply-To: <403413@nixpkgs.nixlore.dev>
References: <403413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403413#issuecomment-2848659945
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't actually stuck, it just takes an absurd amount of time and resources to link due to LTO. I'm trying `mold` and it seems a bit better, but it still takes multiple hours (I'm at 4 and still going). `lld` doesn't work.

We might have to disable LTO.

See also https://github.com/LadybirdBrowser/ladybird/pull/4256
