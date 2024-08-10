From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild list-generations` fails with exit code 141
Date: Sat, 10 Aug 2024 20:58:53 +0000
Message-ID: <333734.c2282276047@nixpkgs.nixlore.dev>
In-Reply-To: <333734@nixpkgs.nixlore.dev>
References: <333734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333734#issuecomment-2282276047
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh -.- that is indeed true! Thank you! I know why I hate shell syntax xD
Yeah - we should fix it in either way... Back when I implemented it, I thought it was a good idea if you have many generations to always be able to see the first line by piping it into the pager, but I personally am more annoyed by having to press `q` to quit it... I am fine with either solution though :)
