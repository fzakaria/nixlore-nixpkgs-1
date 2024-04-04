From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] power-profiles-daemon: 0.20 -> 0.21
Date: Thu, 04 Apr 2024 18:08:07 +0000
Message-ID: <301466.c2037869052@nixpkgs.nixlore.dev>
In-Reply-To: <301466@nixpkgs.nixlore.dev>
References: <301466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301466#issuecomment-2037869052
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this via the NixOS test and on my live system. I did not stumbled upon any issues so far.

Tested:

- Plasma 5 integration.
- Waybar integration.
- Bash completion.
- Zsh completion.
- man page.

I'll refrain to merge this myself for a couple of days to leave time for more people to test it. This is not a security fix, there's no urge to merge the PR.
