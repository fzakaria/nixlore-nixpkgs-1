From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Mon, 22 Sep 2025 15:44:53 +0000
Message-ID: <420722.c3319829316@nixpkgs.nixlore.dev>
In-Reply-To: <420722@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#issuecomment-3319829316
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I wasn't aware of the breaking change as I am using the unstable branch and haven't got any issues upgrading to 0.12.5.
I wasn't responsable for backporting the pr though and never tested the stable version.

As it is a breaking change, I'd say that reverting the backport would be better for now.
With the release of 25.11 the module can be upgraded together with the package.

That's just what I think the best solution would be, but I maybe a breaking change that would backport this pr (together with some documentation) could be better.
