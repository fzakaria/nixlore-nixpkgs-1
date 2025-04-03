From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update solargraph gem and rubyPackages
Date: Thu, 03 Apr 2025 20:06:49 +0000
Message-ID: <395060.c2776805955@nixpkgs.nixlore.dev>
In-Reply-To: <395060@nixpkgs.nixlore.dev>
References: <395060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395060#issuecomment-2776805955
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH I'm pretty sure it was something like that when I tried to run it originally which is why I had to give up 🤷

I think it's because staging has a lot of other mass rebuilds going on, so `nixpkgs-review` on such PR doesn't make any sense.

> in contrary staging doesn't have hydra running, so any nixpkgs-review will require rebuiding everything including stdenv

Yep, that pretty much sums it up. I guess let's move back to master, sorry for the confusion.
