From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud*: build from source
Date: Tue, 06 May 2025 19:15:14 +0000
Message-ID: <354035.c2855651019@nixpkgs.nixlore.dev>
In-Reply-To: <354035@nixpkgs.nixlore.dev>
References: <354035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354035#issuecomment-2855651019
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is quite interesting, but I don't see what the benefit is over using the pre-built archives. @onny maybe you can explain a bit what your motivation is?

building from source has the benefits that you can easily patch things or include important security fixes or try feature branches.
on the other hand, building the source in a web app might be the same as building any other software from source. you dont have to trust the tarball that anything in there is correct
