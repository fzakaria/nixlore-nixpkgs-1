From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.6.25 -> 2025.6.30
Date: Tue, 01 Jul 2025 14:21:49 +0000
Message-ID: <421494.c3024260176@nixpkgs.nixlore.dev>
In-Reply-To: <421494@nixpkgs.nixlore.dev>
References: <421494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421494#issuecomment-3024260176
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] any change of upstream are verified
- [x] the motives for any special packaging choices are documented
- [ ] all depending packages build
- ~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~
- ~patches that are remotely available are fetched rather than vendored~

##### Comments

Tried to use some of the new or fixed extractors but none of the test urls worked without cookies, or gave 4xx errors. Tested some more mainstream sites and it worked well.
