From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-disk: fix missing libstdc++.so.6
Date: Thu, 03 Apr 2025 14:54:30 +0000
Message-ID: <391887.c2776067693@nixpkgs.nixlore.dev>
In-Reply-To: <391887@nixpkgs.nixlore.dev>
References: <391887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887#issuecomment-2776067693
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are you using `nixfmt-rfc-style` ?
> 
> Is this what you're supposed to use? I didn't find any mention of the formatter in the docs, so I assume you just go with the _flow_. Which is rather strange (and annoying to not being able to rely on a formatter to do its job). There should be a formatter in the `flake.nix` too. Or is this too of a controversial topic for Nixpkgs?

Please read carefully before writing comments: https://github.com/NixOS/nixfmt
