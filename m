From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: fix test by creating Gitolite repositories
Date: Wed, 15 Jan 2025 17:22:46 +0000
Message-ID: <373522.c2593528233@nixpkgs.nixlore.dev>
In-Reply-To: <373522@nixpkgs.nixlore.dev>
References: <373522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373522#issuecomment-2593528233
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OfBorg parses attribute paths from commit messages, and "nixos/public-inbox" isn't one of them. (nixosTests.public-inbox would be though.)
> 
> @alyssais Should I rather use `nixosTests.public-inbox` as a prefix of the commit message then?

Up to you I think — I don't think it's much of a convention to do that for tests, but I haven't checked.
