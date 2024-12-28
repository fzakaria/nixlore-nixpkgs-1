From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: support `doas`
Date: Sat, 28 Dec 2024 09:39:03 +0000
Message-ID: <366527.c2564281800@nixpkgs.nixlore.dev>
In-Reply-To: <366527@nixpkgs.nixlore.dev>
References: <366527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366527#issuecomment-2564281800
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, this is for sure a feature request, not a bug. 

Using `doas` has mostly worked fine for me over the years apart from some few cases where the shim is needed. 
Since the shim works fine as a workaround i agree its probably not worth adding any complexity. 


I would just like to point out that some projects provide a way for user to define what command to run for elevating the privileges. Such as in [deploy-rs](https://github.com/serokell/deploy-rs), you can set the option `sudo = "doas -u";`.
I'm guessing that approach would potentially support future users of systemd [run0](https://www.freedesktop.org/software/systemd/man/256/run0.html) too, but it's a really niche use case.
