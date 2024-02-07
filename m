From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Wed, 07 Feb 2024 22:45:57 +0000
Message-ID: <287043.c1933060123@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1933060123
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm strongly against removing features entirely without a deprecation period. It means that users have no warning period, and if they want to maintain a secure system, they have exactly 1 month to deal with it (the stable overlap between NixOS releases) from the first time they hear about it, which is not a lot.
