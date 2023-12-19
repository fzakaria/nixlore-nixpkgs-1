From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 19:59:07 +0000
Message-ID: <275484.c1863395186@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1863395186
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how about adding an `advertiseHttp3` option or some such that adds it?

I don't know of an alternative way to do this automatically.
There may be variations where you end up with 2 copies of the header, but elsewhere there are none at all. So the best way is to specify manually in the right places.
