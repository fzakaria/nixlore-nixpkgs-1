From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Mon, 27 Jan 2025 21:49:07 +0000
Message-ID: <374070.c2616968779@nixpkgs.nixlore.dev>
In-Reply-To: <374070@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#issuecomment-2616968779
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reviewed on my phone, so kind of terse.
> 
> Can't `recyclarr` get away with running as a `DynamicUser=true` service? It shouldn't interact with many on-disk files unless I'm missing something?

In theory, that should be possible, but I am not a fan of being unable to pin the UID and GID to ensure consistency across multiple system when needed and therefore tend to use specific user and group options.
