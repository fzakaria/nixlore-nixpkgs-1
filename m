From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blackjax: disable failing tests
Date: Mon, 27 Jan 2025 22:53:04 +0000
Message-ID: <377350.c2617066483@nixpkgs.nixlore.dev>
In-Reply-To: <377350@nixpkgs.nixlore.dev>
References: <377350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377350#issuecomment-2617066483
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These precision/flakiness issues seem unfortunate, but at the same time it's hard to say anything is clearly wrong here?

Yes, according to me, it's more about version mismatches and architecture specificity than a packaging error.
So I am not too worried about the package.
But what is sure is that we loose a bunch of times handling those false positives...
