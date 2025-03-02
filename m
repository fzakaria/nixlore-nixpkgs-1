From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Sun, 02 Mar 2025 21:22:55 +0000
Message-ID: <385908.c2692914503@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2692914503
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using the pre-compiled versions for many platforms at work, chip vendors test with them as well, habbit?

It's very likely built from exactly the same source, just by arm instead of us.

> I didn't think to use it from pkgsCross. I've noticed it's built from source and takes quite some time, but I guess it's one-time thing until I update nixpkgs on my machine/project, which takes quite some time.

We can cache it on hydra if there is enough demand.
