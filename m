From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: enable on unix platforms
Date: Thu, 05 Sep 2024 02:05:03 +0000
Message-ID: <339149.r2281717602@nixpkgs.nixlore.dev>
In-Reply-To: <339149@nixpkgs.nixlore.dev>
References: <339149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339149#pullrequestreview-2281717602
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with @eclairevoyant 's [comment](https://github.com/NixOS/nixpkgs/pull/339149#discussion_r1742301489) and suggest removing `meta.platforms`, but I don't think it's wrong to specify `platforms.unix` explicitly, since this package targets unix shells, as @emilazy  [said](https://github.com/NixOS/nixpkgs/pull/339149#issuecomment-2326937038).
In any case, I don't think this is a blocker, so I'll merge it.

Thanks for your contribution! Welcome to nixpkgs🎉

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
