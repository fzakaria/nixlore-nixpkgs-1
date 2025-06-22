From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/OWNERS: add kernel team to linux-kernels.nix
Date: Sun, 22 Jun 2025 17:03:06 +0000
Message-ID: <418960.c2994324449@nixpkgs.nixlore.dev>
In-Reply-To: <418960@nixpkgs.nixlore.dev>
References: <418960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418960#issuecomment-2994324449
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any idea why the maintainer pings stopped working for kernel updates?

Could you point me at a PR where you *expect them to work*? And maybe one where they actually worked?

I just looked up a random one: #415554. This PR only touches a .json file which can never be detected / pinged with the current logic (which replicates the logic that OfBorg used). So I doubt a change like this *ever* pinged maintainers.

As long as we don't have better maintainer pings, you *need* to specify a code owners entry in cases like this.
