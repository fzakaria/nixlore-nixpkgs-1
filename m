From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Sat, 15 Feb 2025 12:05:47 +0000
Message-ID: <381862.c2660891314@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2660891314
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> collect arguments for and against this change

Multiple problems and multiple solutions have been discussed. Not sure if this format would do the landscape justice, but we'll see.

> stop assuming that `pkgs` and `nixos` are used with the one revision of `lib`,

The current stability and simplicity do prevent problems, and most of all, user-facing complexity.
`lib` should not nearly be the main character in our story, let's say. It can be a lot of fun to obsess over changes, but they generally don't impact users at all, while proportionally they do cause a lot of work for them.

A complete redesign that lives besides a legacy `lib` lib seems more appropriate to me, but I would hold off on that until pipe operators are accepted, and then get everyone on board of a redesign, including everyone who has worked on alternative libraries.
Only under those conditions do I think we could carefully push significant change onto users.
