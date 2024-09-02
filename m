From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add customPath support for non-standard PyPI directory structures
Date: Mon, 02 Sep 2024 21:50:30 +0000
Message-ID: <335990.c2325327114@nixpkgs.nixlore.dev>
In-Reply-To: <335990@nixpkgs.nixlore.dev>
References: <335990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335990#issuecomment-2325327114
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot review this change. Please split the formatting into it's own commit.
> 
> Also I think you are understanding this completely wrong. We are relying on none well documented redirects which explicitly do not require parts of the hash. If those files cannot be downloaded without those hashes, it is out of scope of fetchPypi.

@SuperSandro2000 , Okay so with that being said you would recommend I stick with `fetchurl`? I can close this PR then, especially since @philiptaron has yet to respond.
