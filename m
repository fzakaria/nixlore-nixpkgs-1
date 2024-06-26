From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termius: 8.1.2 -> 8.12.9
Date: Wed, 26 Jun 2024 08:00:46 +0000
Message-ID: <322592.r2141037464@nixpkgs.nixlore.dev>
In-Reply-To: <322592@nixpkgs.nixlore.dev>
References: <322592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322592#pullrequestreview-2141037464
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`termius` seems to be a leaf package that's not used by anything else. I'll give it some time for a maintainer to approve before mergin but this looks good to go.

Result of `nixpkgs-review pr 322592` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- termius

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
