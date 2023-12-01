From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 15:15:58 +0000
Message-ID: <269551.c1836288922@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1836288922
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixos.org/manual/nixpkgs/stable/#part-stdenv and https://nixos.org/manual/nixpkgs/stable/#chap-language-support exist and cover the basics.

I'm really looking for something that covers the same points I do in the message. Both of those resources almost exclusively assume you're building from source, just like the nix.dev tutorial does, and a very common reason people are trying to run downloaded binaries is because it's a proprietary program and downloading a binary is the only option they're given. I want to highlight that approaches exist for that case, too.

> If you've already gone through the effort of doing that, why not just add it as section to the manual instead and link it?

The bewildering nature of this for a new user has tremendous stop energy. I feel like having solutions immediately present in the message mitigates that significantly. Short error messages are great for "oh, oops" problems. This is a very different category.

Remember that this message really isn't for people like you and me. We'd figure it out regardless, and once we do know about the issue, we're very unlikely to see the message again, because we know not to do this. It is, most of all, for all those people who would have just given up and concluded something along the lines of "nixos doesn't work".

> The manual even has CI checks that all mentioned options actually exist, what you described is _less_ of an issue if this piece of documentation was in the manual rather than embedded into a binary file.

I think you missed the point on this. The link won't necessarily go to the version of the manual matching the version of nixpkgs the user is running from.
