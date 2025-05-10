From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud*: build from source
Date: Sat, 10 May 2025 07:39:54 +0000
Message-ID: <354035.c2868607198@nixpkgs.nixlore.dev>
In-Reply-To: <354035@nixpkgs.nixlore.dev>
References: <354035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354035#issuecomment-2868607198
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but it could result in quite fatal ones. For example if a new app is added an shipped, but we don't notice it and something important relies on it, then we might break instances completely. I agree it's "just" a bug, but nevertheless something to consider.

That's fair.

I wouldn't want to diverge from what upstream recommends, to me the risk of subtle runtime-only issues is too high in this case.

My point was mainly that this is a desirable property and I wanted to understand the reasoning against it, so thanks for elaborating.

> Using diffoscope might be enough to reproduce the entire build process without having to rely on guessing or private information.
>
> I might give this a shot some day, maybe upstream could make use of it in some capacity as well ;)

I'd expect that to help with making a good call here, so this would be highly appreciated. Thanks!
