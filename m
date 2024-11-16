From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Sat, 16 Nov 2024 11:30:30 +0000
Message-ID: <345941.c2480530162@nixpkgs.nixlore.dev>
In-Reply-To: <345941@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#issuecomment-2480530162
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to reviewers: I get how constant nixfmt can be annoying but in this change what we were dealing with was like 4 lines of excess diffs. I think the review criteria can be relaxed a little bit as this change was a net improvement for nixpkgs.

I generally agree that nitpicking can be quite annoying. And I agree that we should merge quickly when PR are a net improvement.

However, to be honest, this PR didn't get nitpicked too much. The author only got "LGTM" and minor fixes. I think this is just an issue with expectations not at the right place, because here, the number of comments and asked changes is still low, from my perception.

The author didn't even explained why they closed it. Maybe they just simply don't care any more about this package. 

 (If you want an example of a PR with only a moderate amounts of comments, see https://github.com/NixOS/nixpkgs/pull/312381 for instance (62 comments, most of them *after* the initial maintainer approved). I'm sure we can easily find worse examples).
