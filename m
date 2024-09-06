From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: remove custom logic for lists
Date: Fri, 06 Sep 2024 22:32:51 +0000
Message-ID: <340202.c2334899343@nixpkgs.nixlore.dev>
In-Reply-To: <340202@nixpkgs.nixlore.dev>
References: <340202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340202#issuecomment-2334899343
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also extend/adjust the test suite [here](https://github.com/NixOS/nixpkgs/blob/45ac614560df39fbd0cf580544dac2764f30484f/lib/tests/modules.sh#L429-L430). In particular one test to make sure the error still happens for different lists, but one test to ensure the error doesn't happen for the same list :)
