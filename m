From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 20:36:08 +0000
Message-ID: <332229.c2278720984@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2278720984
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exactly, I wonder why. This will likely break auto updaters like ryantm bot. @DontEatOreo could you investigate?
> 
> At worst we might need to wrap the update script with `makeBinPath` or something.

Figured it out - see https://github.com/NixOS/nixpkgs/pull/332229/commits/a71c2d6d7bf2ae3aa73202870908e36def870e25 🙂 

Thanks for the collaboration - let's get this merged and backported 🚀
