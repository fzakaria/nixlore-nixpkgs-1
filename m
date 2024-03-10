From: "acesyde" <acesyde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitversion: init at 5.12.0
Date: Sun, 10 Mar 2024 07:16:32 +0000
Message-ID: <289799.c1987115765@nixpkgs.nixlore.dev>
In-Reply-To: <289799@nixpkgs.nixlore.dev>
References: <289799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289799#issuecomment-1987115765
X-GitHub-Login: acesyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems to be related to macos only with the [gatekeeper](https://developer.apple.com/forums/thread/706442), maybe you should allow the process before using it
> 
> Yeah I found out as much. That's not how gatekeeper works, unfortunately. You can't just whitelist the app. MacOS sees the app as broken/dangerous and that must be fixed on the developer side. I guess in our case the issue is one of the ones described in [the help article on how to resolve such problems](https://developer.apple.com/forums/thread/706379).

I'll try to fix it when my macbook arrives (in couple of weeks)
