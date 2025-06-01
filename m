From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] opera: drop
Date: Sun, 01 Jun 2025 17:53:04 +0000
Message-ID: <411473.c2927615582@nixpkgs.nixlore.dev>
In-Reply-To: <411473@nixpkgs.nixlore.dev>
References: <411473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411473#issuecomment-2927615582
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a leaf package and a security critical component with no active maintainer. Dropping it altogether it probably the right call here. People wanting to use an old version can still use an old nixpkgs pins or vendor the `package.nix` into their config (it is a binary package, the changes in the rest of nixpkgs ecosystem will have a limited impact on it).

I do understand all of that and agree with the reasoning - but it's not covered by our contributing guidelines, especially the part about "acceptable changes for release". It does make exceptions for security critical applications, but only regarding major version updates with breaking changes.

To be clear, I don't want to block this PR, if both of you agree, please go ahead. I'm probably more pointing out that the contributing guidelines might need an update to consider these cases?
