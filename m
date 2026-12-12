From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badvpn: drop
Date: Sat, 12 Dec 2026 13:06:27 +0000
Message-ID: <601011.c7652104992@nixpkgs.nixlore.dev>
In-Reply-To: <601011@nixpkgs.nixlore.dev>
References: <601011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601011#issuecomment-7652104992
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212130627.DL3ufrwk6ZVOZScil_BmsE2_lNdq3smDenao-leHvDs@z>

The point is IMHO here that you are doing that. But as a Distro we, and as Maintainer you, are not just responsible for keeping ourselves save but also our Users. And they don't know the package like you do. Instead they are relying on external judgement to tell them when they should be careful. So maybe it could be marked with knownVulnerabilities as beinig unmaintained upstream? Then there would be at least some amount of informed decision possible.

Anyway i'll also stop arguing here. Please just keep not just your own use cases in mind but also anyone else's who might stumble upon this package.
