From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgeotiff: 1.7.2 -> 1.7.3
Date: Thu, 30 May 2024 13:27:54 +0000
Message-ID: <315042.c2139558139@nixpkgs.nixlore.dev>
In-Reply-To: <315042@nixpkgs.nixlore.dev>
References: <315042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315042#issuecomment-2139558139
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [upstream diff](https://github.com/OSGeo/libgeotiff/compare/1.7.2...1.7.3)
> 
> Yes, I am aware of the fact that single small issue was fixed in this release. […]

Sorry, I should have written a bit more. I just wanted to link to the diff / commit list for the convenience of other reviewers, as

> List of changes:
> https://github.com/OSGeo/libgeotiff/releases/tag/1.7.3

doesn't directly lead to a list of changes. I didn't mean to imply anything about these changes or whether we should bump the version or not. :see_no_evil:

> […] But, we should keep up-to-date

Agreed! :slightly_smiling_face:

---

I'm currently running `nix run nixpkgs#nixpkgs-review -- pr 315042` and will submit my review when that's through. (Yes, I know you indicated you already ran `nixpkgs-review`.)
