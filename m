From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undmg: 1.1.0 -> 1.1.0-unstable-2024-08-02
Date: Fri, 02 Aug 2024 20:12:55 +0000
Message-ID: <331826.c2266078608@nixpkgs.nixlore.dev>
In-Reply-To: <331826@nixpkgs.nixlore.dev>
References: <331826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331826#issuecomment-2266078608
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If upstream makes a new tag, then I will rebase, but the new revision is pretty small and only adds a new feature, so nothing major has changed, and it will still be worth upgrading (IMO) to unstable, if upstream doesn't end up making a tag. 

Will it be possible to be backported to 24.05? Since it's primarily going to serve unfree packages (e.g. Google Chrome *(potentially)* and Shottr, which is unfree too) that get backported to 24.05 with each update
