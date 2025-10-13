From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mason: unbreak
Date: Mon, 13 Oct 2025 17:20:02 +0000
Message-ID: <425403.c3398417257@nixpkgs.nixlore.dev>
In-Reply-To: <425403@nixpkgs.nixlore.dev>
References: <425403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425403#issuecomment-3398417257
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was already an upstream PR, which had been merged but no revision / release made: https://github.com/fumieval/mason/pull/14

I adjusted the comments accordingly and added a "warn after version" thing, because this will surely be fixed whenever there is a new version released.

I also fixed the commit message for the first commit - this was not a `nixfmt` issue, but a previous PR that didn't run the script after adding a maintainer. The change is not just formatting, but actually adds a maintainer.
