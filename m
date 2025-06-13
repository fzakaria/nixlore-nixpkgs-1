From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: viewer graphical corruption with 9070 XT
Date: Fri, 13 Jun 2025 17:25:27 +0000
Message-ID: <416244.c2971035477@nixpkgs.nixlore.dev>
In-Reply-To: <416244@nixpkgs.nixlore.dev>
References: <416244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416244#issuecomment-2971035477
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, good suggestion.  I was mostly opening this just to capture it as a problem in case others run into it.  I've opened a bug with the calibre folks at https://bugs.launchpad.net/calibre/+bug/2114506 to see if I can potentially specify which GPU to use for hardware acceleration to attempt to isolate the problem (without needing to tear the discrete GPU out of my system).
