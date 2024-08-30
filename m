From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Fri, 30 Aug 2024 06:05:44 +0000
Message-ID: <336454.c2320165151@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2320165151
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anyone can present _any_ common place where these URLs are actually surfaced to users I might change my mind about removal.

r-ryantm comments the URL, if changelog is set, see e.g. #338318

and since r-ryantm is the most prolific source of PRs by a huge factor, at nearly double the number of commits of the most prolific human contributor, I'd consider it a common usecase

I personally find it helpful for review, to identify if there's some potential runtime breakage (that can't be caught at buildtime), as well as to know whether a version bump can be backported
