From: "PhilTaken" <PhilTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Fri, 04 Oct 2024 07:43:58 +0000
Message-ID: <340054.c2393047423@nixpkgs.nixlore.dev>
In-Reply-To: <340054@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#issuecomment-2393047423
X-GitHub-Login: PhilTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any scope to support declarative tailnet configuration (a namespace with a list of users + nodekeys, or similar)

I highly doubt it, ime tail-(scale|net) does not lend itself to declarative client configuration. if you want a declarative mesh vpn check out nebula
