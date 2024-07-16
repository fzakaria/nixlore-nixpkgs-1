From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gnucash: 5.6 -> 5.8
Date: Tue, 16 Jul 2024 19:22:36 +0000
Message-ID: <327459.c2231673701@nixpkgs.nixlore.dev>
In-Reply-To: <327459@nixpkgs.nixlore.dev>
References: <327459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327459#issuecomment-2231673701
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no clear ruling on this and the contributor manual explicitly only list vague guidelines and some examples.

In my opinion, the expectation of stable is to remain as it is unless necessitated by critical bugs or external dependencies. Same features but also the same bugs because [some bugs are also features](https://xkcd.com/1172/).

For unstable my attitude towards changes is to default to letting them happen because unstable is where we keep software fresh and breakages (intended or not) are expected.

For stable however, my attitude is that you should have a rather good reason to introduce any changes that could be breaking in any way; more than just the fact that a newer version is available.  
Users don't expect the freshest software on stable but they do expect their workflow to not be broken in any way until the next release.

I'm not familiar with gnucash but if you can say that there's no chance of these changes introducing any changes in behaviour or that this fixes some critical bug then it'd say it's fine but, otherwise, I don't think we should backport.
