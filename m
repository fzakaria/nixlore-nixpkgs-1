From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] teleport_15: 15.3.7 -> 15.4.11
Date: Sun, 08 Sep 2024 10:39:30 +0000
Message-ID: <333434.c2336634961@nixpkgs.nixlore.dev>
In-Reply-To: <333434@nixpkgs.nixlore.dev>
References: <333434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333434#issuecomment-2336634961
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> skimming the release notes it strikes me as a minorly breaking change, why should this be backported @justinas?

What in the release notes stands out as breaking? Generally Teleport follows semver and should not break anything in a minor release.

I'm backporting per:
> Minor versions with new functionality, but no breaking changes

In the backporting criteria.
