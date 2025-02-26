From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: 25.2.11 -> 25.2.26
Date: Wed, 26 Feb 2025 23:03:07 +0000
Message-ID: <385283.c2686403720@nixpkgs.nixlore.dev>
In-Reply-To: <385283@nixpkgs.nixlore.dev>
References: <385283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385283#issuecomment-2686403720
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fwiw the update script should be handling this? Might be better to use that in the future :)

I initially tried to use the script with `nix-shell ./maintainers/scripts/update.nix --argstr package yazi-unwrapped --argstr skip-prompt true`, but I ran into the same issue as described in https://github.com/NixOS/nixpkgs/pull/385283#issuecomment-2686370198, so I did the update manually
