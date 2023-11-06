From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Mon, 06 Nov 2023 15:33:44 +0000
Message-ID: <265556.c1795135587@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#issuecomment-1795135587
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you looked into specific reasons for these failures, and if there are some fixes for them?
> 
> Using (outdated) CPAN dependencies from slimserver-vendor will add additional maintenance overhead.

I am not a perl expert, but the issues range from failing to start to crashes during running. My expectation is that any maintenance overhead would only be born by the slimserver maintainers.
