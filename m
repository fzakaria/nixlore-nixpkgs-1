From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Agda 2.6.4 updates
Date: Wed, 25 Oct 2023 11:53:51 +0000
Message-ID: <262814.c1779101288@nixpkgs.nixlore.dev>
In-Reply-To: <262814@nixpkgs.nixlore.dev>
References: <262814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262814#issuecomment-1779101288
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the grace period would have to delay the scheduled merge of `haskell-updates`. As soon as that branch is merged into `master`, those libraries will be broken, so marking them `broken` is just saving build time.

I don't think enough people care about `agda-prelude` and `functional-linear-algebra` to justify that. I'll report the issues upstream though.
