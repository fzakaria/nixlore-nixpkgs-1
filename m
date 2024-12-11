From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-containers: consolidate capabilities interface
Date: Wed, 11 Dec 2024 12:31:32 +0000
Message-ID: <363574.c2535865176@nixpkgs.nixlore.dev>
In-Reply-To: <363574@nixpkgs.nixlore.dev>
References: <363574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363574#issuecomment-2535865176
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @benley @roberth Can we backport this to 24.11?

It's a grey area, but I'd support it for these reasons
- these two PRs are low risk
- backporting these changes makes future backports of fixes easier
