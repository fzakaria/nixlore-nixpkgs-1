From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sat, 14 Sep 2024 11:51:56 +0000
Message-ID: <340663.c2350964118@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#issuecomment-2350964118
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I think this is a good first effort, but I think I would like to see this script run for all maintainers in `all-maintainers.nix` list and see the results for .e.g.: everyone that didn't contribute for the last 6 months.

Not because we should remove those people, but to test if the script is actually useful and correct. If it is correct, we could start an issue ping all of them to see if they're still interested in nixpkgs and cleanup the ones that aren't.
