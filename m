From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: add router_basicauth plugin
Date: Mon, 23 Dec 2024 22:05:23 +0000
Message-ID: <332335.c2560363942@nixpkgs.nixlore.dev>
In-Reply-To: <332335@nixpkgs.nixlore.dev>
References: <332335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332335#issuecomment-2560363942
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look!

I can confirm the output, yet `nix flake check gitlab:hxtmdev/dav` works but when you remove [the patch](https://gitlab.com/hxtmdev/dav/-/blob/ce5bc4ceb7d98557b1d0ea9882d45492dfe93e76/flake.nix#L16-L21) it complains about
```
error: Unknown UWSGI plugin router_basicauth, available : cgi, php, python2, python3, rack
```
output is the same for the used 24.05 commit in my example and the error can be replicated with nixos-unstable as well.
