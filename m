From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-packages: fix argsOverride
Date: Sun, 18 Aug 2024 08:28:11 +0000
Message-ID: <330834.c2295176295@nixpkgs.nixlore.dev>
In-Reply-To: <330834@nixpkgs.nixlore.dev>
References: <330834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330834#issuecomment-2295176295
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900
Yes, I've tested the update scripts for lqx and zen kernel (update-zen.py).
The linux-libre script didn't work for me even before my PR, as nix-prefetch-svn doesn't print the hash. However, I haven't made any changes that could have broken this script.
Additionally, xanmod does not appear to have an update script, at least not one that I'm aware of?
