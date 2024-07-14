From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Sun, 14 Jul 2024 10:33:49 +0000
Message-ID: <325527.c2227296649@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#issuecomment-2227296649
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can build all other packages from nixpkgs-review with my oauth token from github, but not within the derivation of pulumi.
> > Maybe we should just deactivate checkPhase if it constantly fails due to githubs rate limiting?
> 
> When i tested x86_64-darwin before and it worked, I probably had not invoked the checkPhase stuff.

This should be invoked automatically without any intervention
