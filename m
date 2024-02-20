From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 20:51:31 +0000
Message-ID: <289865.c1955063743@nixpkgs.nixlore.dev>
In-Reply-To: <289865@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#issuecomment-1955063743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we're dealing with #288357 here. I've cherry-picked that PR onto this one and at least eventlet builds now. Everything else is still compiling. @dotlambda could it be that you're running a linux kernel older than 6.6? That might explain why it builds for you.

Indeed, I run 6.1 on my build server and I can reproduce the failure on kernel 6.7.
