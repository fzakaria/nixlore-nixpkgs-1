From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.11.0
Date: Tue, 16 Jul 2024 23:07:41 +0000
Message-ID: <327659.c2231961124@nixpkgs.nixlore.dev>
In-Reply-To: <327659@nixpkgs.nixlore.dev>
References: <327659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327659#issuecomment-2231961124
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, execution and tests are broken because krr's `typer` dependency is waaay too old to simply ignore and use with what Nixpkgs provides. I tried to override it, but there was way too much stuff to override (a commit to the latest relevant version is 4+ years old). Upstream needs to update their stuff... 

I'm closing this PR since it doesn't resolve the problem. Python packaging in Nixpkgs is PITA.
