From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Thu, 19 Oct 2023 11:54:30 +0000
Message-ID: <262047.c1770745800@nixpkgs.nixlore.dev>
In-Reply-To: <262047@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047#issuecomment-1770745800
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a more sophisticated solution

What about [system.forbiddenDependenciesRegex](https://search.nixos.org/options?channel=unstable&show=system.forbiddenDependenciesRegex&from=0&size=50&sort=relevance&type=packages&query=system.forbidden)?

I suppose we could improve the naming. "Dependencies" tends to be quite ambiguous - dependencies of what? The derivation or its outputs?
Also forbidden -> disallowed I guess, for discoverability.
