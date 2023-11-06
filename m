From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FreeIPA Server
Date: Mon, 06 Nov 2023 05:14:16 +0000
Message-ID: <265754.c1794100641@nixpkgs.nixlore.dev>
In-Reply-To: <265754@nixpkgs.nixlore.dev>
References: <265754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265754#issuecomment-1794100641
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The freeipa server is very difficult to package, as it relies on a bunch of custom python code to configure, compile and install.

I have a module which I use to run the server in a docker container, which I'd be happy to share.
