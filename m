From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Thu, 18 Jan 2024 13:03:28 +0000
Message-ID: <281573.c1898441855@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-1898441855
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, there still are many cases where free-form commit titles are a thing, and people shouldn't have to contort themselves around the CI for these.

Absolutely. I've already identified the release process as one of these. Part of the reason for opening this issue is finding out whether others know of more such cases.

> I think the best way would be to start with a small set of rules but which don't make CI red, and then expand as new edge cases are found until it handles most PRs sufficiently well.

I was thinking having a check for `<anything>: <anything>` would be a good first start. This should cover likely >90% of wrong commit titles.

This could then be expanded by the more precise checks (including case checks) as warnings at first until we get a good feeling about them and then have those turn into annoying red flags later.
