From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: remove mold on darwin by default
Date: Wed, 14 May 2025 17:51:59 +0000
Message-ID: <407087.c2881065881@nixpkgs.nixlore.dev>
In-Reply-To: <407087@nixpkgs.nixlore.dev>
References: <407087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407087#issuecomment-2881065881
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you could call this a ZHF fix as it makes it work again on darwin? But Hydra didn't even try to build it as the previously required mold dependency doesn't evaluate on darwin.
