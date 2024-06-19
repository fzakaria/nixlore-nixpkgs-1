From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clevis: add support for parent encrypted zfs datasets
Date: Wed, 19 Jun 2024 20:51:38 +0000
Message-ID: <319359.c2179442230@nixpkgs.nixlore.dev>
In-Reply-To: <319359@nixpkgs.nixlore.dev>
References: <319359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319359#issuecomment-2179442230
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My only comment would be that the lines you changed are getting pretty difficult to read and comprehend

I've tried running it through nixpkgs-fmt, but it didn't do anything (I've opened https://github.com/nix-community/nixpkgs-fmt/issues/331).
If there's "recommended" way of splitting long lines of nix code I'll be happy to apply it here.
