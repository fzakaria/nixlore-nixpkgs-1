From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Sat, 20 Jan 2024 13:23:56 +0000
Message-ID: <282148.c1902093375@nixpkgs.nixlore.dev>
In-Reply-To: <282148@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#issuecomment-1902093375
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I splitted the commits and changed the platform.
It's too bad this doesn't work on aarch64 platforms, since there seems to be more work on them. I guess it is a matter of having the right hash for the platform, so it could be fixed by,
- having multiple hashes for each platform
- changing buildBazelPackage fetcher so it downloades packages for all platforms

Unfortunately I dont have any aarch64-linux machines around to test, so if someone comes along and fixes it that would be nice.
