From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add knownVulnerabilities to old libxml2
Date: Tue, 01 Jul 2025 15:30:10 +0000
Message-ID: <421204.c3024527533@nixpkgs.nixlore.dev>
In-Reply-To: <421204@nixpkgs.nixlore.dev>
References: <421204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421204#issuecomment-3024527533
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of replicating this in various places, it'd be easier to maintain with a conditional on the version in the libxml2 package's meta section itself.
> 
> It also makes it harder to opt out of it (accidentally or intentionally).

There are various ways we could unify this, and I don't want to delay telling users about the deliberate vulnerabilities on painting the rest of the bikeshed.
