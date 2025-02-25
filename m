From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iosched: init module
Date: Tue, 25 Feb 2025 21:43:20 +0000
Message-ID: <318600.c2683363482@nixpkgs.nixlore.dev>
In-Reply-To: <318600@nixpkgs.nixlore.dev>
References: <318600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318600#issuecomment-2683363482
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, one thing I noticed in actual deployment is that this affects loop devices which probably shouldn't have an iosched? I'm actually not quite sure in that regard. Perhaps it can make sense to have a nested queue in some cases?
> 
> It's easy enough to disable using the provided options but perhaps the module should handle that case somehow; either through default config or through documentation.

I’ll prepare a PR.
