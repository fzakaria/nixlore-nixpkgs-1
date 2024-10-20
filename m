From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 15:47:47 +0000
Message-ID: <350030.c2425058212@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2425058212
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `git bisect` should tell you which commit broke your setup.
> 
> But wouldn't this then be to try to build the whole system somehow with a different revision of nixpkgs?

Yes.

> And what package this even is which breaks? It's somewhere in building `etc` or `udev-rules`, but how to test this directly from nixpkgs so I can utilize git-bisect?

It depends on how you build/deploy your system(s), but here's one way to do it: `nixos-rebuild build -I nixpkgs=/path/to/local/nixpkgs`
