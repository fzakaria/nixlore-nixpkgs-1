From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-ipmi failes to get local ipmi data
Date: Thu, 04 Jan 2024 16:59:56 +0000
Message-ID: <278720.c1877449689@nixpkgs.nixlore.dev>
In-Reply-To: <278720@nixpkgs.nixlore.dev>
References: <278720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278720#issuecomment-1877449689
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello @snaar thanks for you opinion,
as I tried to get it running, I was really disappointed  that there is a nix package but it was not working.
And it took me quite some time to figure out how it works, as only `user=root` is not enough.

So better doc would be very welcome.

Probably to add a "dirty" config parameter as described above, only a bit better naming
So not run it as root by default, but give kind of the option for id in a documented way would be nice.
