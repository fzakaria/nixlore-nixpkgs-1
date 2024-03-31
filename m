From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Sun, 31 Mar 2024 22:19:07 +0000
Message-ID: <281975.c2028931094@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-2028931094
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sudoforge I'm kinda swamped today, please feel free to take it over, especially since the PR already merged. Your guess is right, there's not much we can do if the user only adds the package to their environment, without activating the actual nixos service and udev rules. I think some sort of notation, somewhere, though, makes sense.

It's clear you tried to find the right path and it wasn't obvious; if we can make that better for others, even in a small way, its seems good.
