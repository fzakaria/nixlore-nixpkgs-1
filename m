From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.parity70: mark non-free
Date: Mon, 06 Nov 2023 22:54:34 +0000
Message-ID: <265873.c1796992147@nixpkgs.nixlore.dev>
In-Reply-To: <265873@nixpkgs.nixlore.dev>
References: <265873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265873#issuecomment-1796992147
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the fence on whether Parity is free or non-free but on the reason cited I don't believe that forcing to contribute changes is a reason to consider it as non-free. (This is a personal belief)

Regarding Debian tests, I agree this fails the dessert island test but I don't think it fails the dissident test.

The license requires:

> Publish all source code for the software in the preferred form for making changes through a freely accessible distribution system widely used for similar source code

So, for example changes could be made available via an onion hosted forge, torrent, or other anonymizing overlay networks and there is no requirement for notification nor discoverability beyond being freely accessible.

I am searching for NixOS policy regarding non-free markings.
