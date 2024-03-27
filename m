From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Wed, 27 Mar 2024 23:19:34 +0000
Message-ID: <278981.c2024141962@nixpkgs.nixlore.dev>
In-Reply-To: <278981@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#issuecomment-2024141962
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And I would have liked to share the issues I saw with the then current code as part of a thorough review, which would have been likely tomorrow.
>
> If you spotted actual issues I'm happy to wait. But the only thing you brought up is a wrong license which I can't confirm.

I can confirm that the licensing is correct, other than I thought initially.
I would have pointed that out in that review as well.

Not everything in a review has to be actionable or a suggestion.
It may also be just double-checking things like licensing.

Especially given that the difference between `AGPL-3.0` and `AGPL-3.0-or-later` is a common pitfall.

`mollysocket` is indeed licensed under `AGPL-3.0-or-later`. See <https://github.com/mollyim/mollysocket/blob/1.3.0/Cargo.toml#L5>.

Please don't expect a review from me now, though.
