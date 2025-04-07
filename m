From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yabridge build fails with unknown compiler error
Date: Mon, 07 Apr 2025 17:57:56 +0000
Message-ID: <395533.c2784139868@nixpkgs.nixlore.dev>
In-Reply-To: <395533@nixpkgs.nixlore.dev>
References: <395533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395533#issuecomment-2784139868
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wine 10.5 might fix it.
>
> also, why is yabridge built with wine staging? it seems to build just fine with wine stable.

@yshui It's using wine staging because the yabridge docs specify that it requires it: https://github.com/robbert-vdh/yabridge?tab=readme-ov-file#usage.

> Wine 10.5 will fix it. [This bug](https://bugs.winehq.org/show_bug.cgi?id=58006) being fixed is listed in the [changelist](https://gitlab.winehq.org/wine/wine/-/releases) for 10.5.

Thanks @Nanotwerp! Every time I tried searching their bugzilla instance, it wouldn't load and I just gave up looking further. It looks like they're having a hard time with AI scrapers 😞
