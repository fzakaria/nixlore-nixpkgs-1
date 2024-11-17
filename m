From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of reliable feedback channel for PRs
Date: Sun, 17 Nov 2024 15:02:09 +0000
Message-ID: <356607.c2481307683@nixpkgs.nixlore.dev>
In-Reply-To: <356607@nixpkgs.nixlore.dev>
References: <356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356607#issuecomment-2481307683
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether GitHub actions (for evaluation, see #355847 ) can easily add a comment if the author has blocked any of the maintainers that would be review-requested.

If we solve this through automatism, maybe it can even be done in a more generic way, not depending on maintainer GitHub accounts. Like: A bot account writes a comment when the one week feedback period is over. This comment is only posted if no maintainer GitHub account was blocked within that week (not sure whether this is possible to determine, though). The bot account could also react to a `procmail` and/or `matrix-commander` component to forward review comments received over other communication channels registered by maintainers.
