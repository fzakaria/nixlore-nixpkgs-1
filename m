From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 29 Oct 2023 14:00:40 +0000
Message-ID: <262469.r1702966809@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#pullrequestreview-1702966809
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a library, not an application.
If it is an application, it doesn't bother us too much if we don't notice that the package is broken because of missing tests.
The only people who care are the users of that package.
However, if it is a library, all packages that depend on it will be broken.
It may appear as an obvious bug, such as a crash, or as an unrecognizable bug in the system, such as different computation results.
In the latter case, it can make the entire nixpkgs package unreliable.

Being the maintainer of a package means that we are responsible for that package. We must take the utmost care to ensure that the package does not break, and if it does, we must take appropriate action.
To do that, we need properly executed tests.
