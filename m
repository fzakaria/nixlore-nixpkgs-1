From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix availability of libexec tools
Date: Wed, 02 Apr 2025 19:34:16 +0000
Message-ID: <395155.c2773527157@nixpkgs.nixlore.dev>
In-Reply-To: <395155@nixpkgs.nixlore.dev>
References: <395155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395155#issuecomment-2773527157
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunatelly, I can't judge on the purpose of those additional programs,

Well, the use case I have is to imperatively unlock keys via
`gpg-preset-passphrase`, so that any process depending on them can run without
user input. 

> Note: Due to the large number of package rebuilds, this pull request should
> probably be targeted to the `staging` branch -- [maybe after being rebased
> onto a merge base of `master` and
> `staging`](https://github.com/NixOS/nixpkgs/blob/b19d7721ae9325afb9ba3729a09a18d203ccd6e6/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).

Thanks for the information, done!
