From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildcatrust: use pep517 builder
Date: Tue, 26 Dec 2023 16:36:05 +0000
Message-ID: <272589.c1869652684@nixpkgs.nixlore.dev>
In-Reply-To: <272589@nixpkgs.nixlore.dev>
References: <272589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272589#issuecomment-1869652684
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems fine - we need to take some care to avoid introducing a dependency loop into building cacerts but flit-core should be fine.

We used to use setuptools for bootstrapping python3Packages, now we use flit-core (to get build & installer), so if push comes to shove, we cann use the bootstrap version of flit-core, that depends on nothing fancy at all.
