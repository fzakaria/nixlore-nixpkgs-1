From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] python311Packages.afdko: fix tests due to new year
Date: Sun, 14 Jan 2024 22:15:09 +0000
Message-ID: <280957.c1891089015@nixpkgs.nixlore.dev>
In-Reply-To: <280957@nixpkgs.nixlore.dev>
References: <280957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280957#issuecomment-1891089015
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I would probably have disabled the test, but thought it better to just follow master.

I think the idea is that upstream will never be wrong for long and we'll probably never be keeping one release for more than a year. Hopefully upstream themselves will tire of fixing the test and sort it out properly.
