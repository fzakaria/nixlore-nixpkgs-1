From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix darwin build
Date: Mon, 30 Dec 2024 19:03:32 +0000
Message-ID: <369253.c2565822241@nixpkgs.nixlore.dev>
In-Reply-To: <369253@nixpkgs.nixlore.dev>
References: <369253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369253#issuecomment-2565822241
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Thanks. I sadly don't have access to the community builder to reproduce.

I am told (in Matrix) that we may want to try to disable sandbox completely and see if it changes anything: `--option sandbox false`. Would it be possible for you try it out and report back if anything changes? Thanks.
