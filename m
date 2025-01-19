From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gale: fix build, 1.1.4 -> 1.2.2
Date: Sun, 19 Jan 2025 12:56:08 +0000
Message-ID: <370405.c2600849028@nixpkgs.nixlore.dev>
In-Reply-To: <370405@nixpkgs.nixlore.dev>
References: <370405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370405#issuecomment-2600849028
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Redhawk18 what do you think, should I also be backporting the version updates?

I backported them in cockpit. I think this should be backported too because it's the kind of software that is more like rolling release where older versions stop being useful because they interact with some platform that may change rules.
