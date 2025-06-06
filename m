From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Fri, 06 Jun 2025 07:47:25 +0000
Message-ID: <414001.r2904083544@nixpkgs.nixlore.dev>
In-Reply-To: <414001@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#pullrequestreview-2904083544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I misunderstood this PR.. Is it intentional that there are now both a `gentium` and a `gentium-plus` packages (and a `gentium-book`)? If so, why not simply make the PR have the following commits:

```
gentium: 6.200 -> 7.000
gentium-plus: init at 7.000
gentium-book: init at 7.000
```

And if you think a package like `sile` should use `gentium-plus` and not `gentium` from some reason, do that in a separate commit per package, and explain why. The renaming intention here is simply unclear to me.
