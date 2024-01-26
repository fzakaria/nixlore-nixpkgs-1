From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/cosmic: init; nixos/cosmic-greeter: init
Date: Fri, 26 Jan 2024 17:44:40 +0000
Message-ID: <267099.c1912443547@nixpkgs.nixlore.dev>
In-Reply-To: <267099@nixpkgs.nixlore.dev>
References: <267099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267099#issuecomment-1912443547
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK. There are tradeoffs. If you `nixos-rebuild switch` it may be nice to get the new portal. However IDK how stable the APIs between the portal and compositor is. It may be best to keep it version-locked so that you keep using the current version until you re-launch your session.

I would prefer to pin the exact version unless we hit some issue that requires us to reference the current version in `/run/current-system/sw/bin/`.
