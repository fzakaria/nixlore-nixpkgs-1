From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint3: 3.0.1 -> 3.1.2, import C99 compliance patch
Date: Wed, 01 Jan 2025 15:53:25 +0000
Message-ID: <369978.c2567058683@nixpkgs.nixlore.dev>
In-Reply-To: <369978@nixpkgs.nixlore.dev>
References: <369978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369978#issuecomment-2567058683
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I try to build I just get the `yes`. 
> checking whether g++ accepts -std=c++11... yes
= yes
...
= yes

looks like there is a cmake build.  maybe that one works a little better.
