From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTest.nix-upgrade: init
Date: Thu, 22 Aug 2024 12:37:44 +0000
Message-ID: <335672.c2304566685@nixpkgs.nixlore.dev>
In-Reply-To: <335672@nixpkgs.nixlore.dev>
References: <335672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335672#issuecomment-2304566685
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS upgrade does not use nixos-rebuild switch due to the cost+annoyance of the instantiation needing
system.includeBuildDependencies.

You could technically list statically the dependencies required like installer tests does it, if you really wanted to test it this way.
