From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.schedula: init at 1.5.62
Date: Wed, 02 Jul 2025 12:39:55 +0000
Message-ID: <421536.c3027724993@nixpkgs.nixlore.dev>
In-Reply-To: <421536@nixpkgs.nixlore.dev>
References: <421536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421536#issuecomment-3027724993
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks! However, the logs report 5 failures and 96 successes on darwin. I think we should:
> > ```
> > 1. Try `__darwinAllowLocalNetworking = true`
> > 
> > 2. Skip the failing tests
> > ```
> 
> I'm not using Darwin enough, so cannot maintain it not regressing on Darwin. If someone else wants to step up to maintain it on Darwin, they're welcome to, but I'd prefer to land this on Linux only for now.

Fair enough
