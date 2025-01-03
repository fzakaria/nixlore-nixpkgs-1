From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.collectModules: improve readability by replacing implication
Date: Fri, 03 Jan 2025 00:43:06 +0000
Message-ID: <369792.r2528448280@nixpkgs.nixlore.dev>
In-Reply-To: <369792@nixpkgs.nixlore.dev>
References: <369792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369792#pullrequestreview-2528448280
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`->` conveys the meaning well for me, but I guess it's a niche operator, unlike `||`.

I guess you could also do a De Morgan and flip the branches to pick out the bad case instead of the good cases, but it's all the same to me.

Reviewed-by: roberth <roberth@users.noreply.github.com>
