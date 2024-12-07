From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: fix startup failure
Date: Sat, 07 Dec 2024 17:15:27 +0000
Message-ID: <362218.c2525250003@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218#issuecomment-2525250003
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use a self signed cert on one install and a lets encrypt on another and have never experienced this problem. What cert are you using?

We can probably just drop all the count logic. systemd has a service timeout of its own.
