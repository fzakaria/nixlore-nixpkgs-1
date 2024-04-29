From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] treewide: pin zig package in top-level instead of the function
Date: Mon, 29 Apr 2024 21:10:53 +0000
Message-ID: <307268.c2083669561@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268#issuecomment-2083669561
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How exactly? The version is clearly stated at all-packages.nix.

nixos-search and some lsps do not indicate exactly how they are called. And all-package.nix is becoming fat and annoying, as by-name is already actively avoiding it.

> The "less likely" people that want to override it will have an annoyance to deal, and well, rejecting minorities' concerns is not a nice thing.

Isn’t it said that zig “breaks often”? Do we really need to take so much care (they can still do if we don't) of users who need to use override to jump between major versions instead of just adding some patches and parameters? I even doubt whether there are really more than 3 such users?
