From: "vaisriv" <vaisriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Fri, 08 Aug 2025 19:49:48 +0000
Message-ID: <418309.c3169125727@nixpkgs.nixlore.dev>
In-Reply-To: <418309@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#issuecomment-3169125727
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the main issue/blocker for this PR right now is that we have to wait on the the [pythonPackages.timple PR](https://github.com/nixos/nixpkgs/pull/418308) to be merged as:
1. timple is a dependency of fastf1
2. the timple pr contains the commit adding me to the maintainers list
