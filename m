From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Wed, 13 Dec 2023 08:05:12 +0000
Message-ID: <273220.c1853437293@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1853437293
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a human.  When I do stuff concerning a package and see `foo` in `meta.maintainers`, I evaluate `lib.maintainers.foo.github` and mention that name.  (Ideally I wouldn't have to, as they're preferably the same string, but that's a tangent.)  Now I won't be able to do this, as you very strongly wanted to remove this information (done in PR #273332)

EDIT: note that this is not some theoretical scenario.  I've been doing that commonly for years.  The theoretical part is that I'll run into _your_ package in particular, which is why I'm fine with dropping myself out of this topic.

If I reach you by other means, you either
- won't react on those PRs/issues; that's quite a significant obstruction to maintainership, or
- will react and thereby reveal the github handle, which makes me wonder what's the point of not publishing it in the first place.

I'm sorry.  I'll engage much less in this discussion.  I tried but this doesn't look like going anywhere productive.  We're talking past each other.  Feel free to find better ways, but I think it won't be easy to shape policies in discussion focused around a single person.
