From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jiten
Date: Sat, 02 Dec 2023 06:46:25 +0000
Message-ID: <271600.c1837062787@nixpkgs.nixlore.dev>
In-Reply-To: <271600@nixpkgs.nixlore.dev>
References: <271600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271600#issuecomment-1837062787
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AttributeError: 'Cookie' object has no attribute 'name'

That's truly baffling, but probably an upstream bug in jiten. I don't get why it's happening though, since the cookies in the jar should be the stdlib ones? which have the right attribute already? https://github.com/python/cpython/blob/3.12/Lib/http/cookiejar.py#L743-L780
