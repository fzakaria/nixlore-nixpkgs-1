From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 24.05]: toot: 0.42.0 -> 0.47.0
Date: Wed, 11 Dec 2024 08:49:41 +0000
Message-ID: <359547.c2535212951@nixpkgs.nixlore.dev>
In-Reply-To: <359547@nixpkgs.nixlore.dev>
References: <359547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359547#issuecomment-2535212951
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa what is the policy here? I assume we don't backport to 24.05 then?

Also: The `term-image` package seems to be _optional_ for `toot`, so I assume we could just not pass it to the derivation and be fine with that?
Otherwise we would need to cherry-pick 9675082459ed on this PR.
