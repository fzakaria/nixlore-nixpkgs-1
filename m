From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: wrap with x11 libraries
Date: Sun, 03 Mar 2024 00:58:29 +0000
Message-ID: <290409.c1974963805@nixpkgs.nixlore.dev>
In-Reply-To: <290409@nixpkgs.nixlore.dev>
References: <290409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290409#issuecomment-1974963805
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 290409` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package built:

It builds and runs. I ran `./results/onagre/bin/onagre` and the menu pops out. However, when I try to run it again (to take a screenshot to show that it works), it automatically selects (and runs) the first result and exits. Is anyone else experiencing this?
