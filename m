From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nbqa: add passthru.withTools
Date: Sun, 22 Sep 2024 22:01:21 +0000
Message-ID: <343632.c2366983646@nixpkgs.nixlore.dev>
In-Reply-To: <343632@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632#issuecomment-2366983646
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I didn't apply nixfmt for now in order to keep the diff minimal. Any suggestion for making both happen?
> 
> A separate commit applying `nixfmt` (and only that) before the commit with the functional change would make it easy to review the functional change separately.

Do you mean after? The problem is that introducing `let ... in` would indent everything by two spaces.
