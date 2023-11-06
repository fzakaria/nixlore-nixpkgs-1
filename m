From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Mon, 06 Nov 2023 15:12:48 +0000
Message-ID: <265556.c1795058434@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#issuecomment-1795058434
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[..]
> I'm working on a more resilient change which will source and build all the perl modules ourselves, but using the exact versions upstream vendors in https://github.com/Logitech/slimserver-vendor/tree/public/8.3/CPAN

Have you looked into specific reasons for these failures, and if there are some fixes for them?

Using (outdated) CPAN dependencies from slimserver-vendor will add additional maintenance overhead.
