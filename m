From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix missing atomic ops errors on risc-v
Date: Sun, 19 Nov 2023 19:50:26 +0000
Message-ID: <268067.c1817959561@nixpkgs.nixlore.dev>
In-Reply-To: <268067@nixpkgs.nixlore.dev>
References: <268067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268067#issuecomment-1817959561
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing due to https://github.com/NixOS/nixpkgs/pull/268067#discussion_r1398321911.

I'll apply the workaround to cmake in another pr so risc-v is not blocked for another 1-2 staging cycles, then once #145377 is in I'll remove all workarounds.
