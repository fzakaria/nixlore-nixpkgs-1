From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: cleanup unnecessary generic function
Date: Thu, 25 Jan 2024 19:59:42 +0000
Message-ID: <281785.c1910900657@nixpkgs.nixlore.dev>
In-Reply-To: <281785@nixpkgs.nixlore.dev>
References: <281785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281785#issuecomment-1910900657
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can ignore the `pkgs/by-name` failure, the PR can be merged even if it's red without causing problems. The fix for this is already merged with https://github.com/NixOS/nixpkgs/pull/283017, though it'll take some time for it to be applied.
