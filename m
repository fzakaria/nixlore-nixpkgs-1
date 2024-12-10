From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-auth: 4.0.2 -> 4.1.6
Date: Tue, 10 Dec 2024 17:21:00 +0000
Message-ID: <357503.c2532339062@nixpkgs.nixlore.dev>
In-Reply-To: <357503@nixpkgs.nixlore.dev>
References: <357503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357503#issuecomment-2532339062
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This update fixes a security issue and should thus be backported to NixOS 24.11.
> 
> I am not sure how urgent [ente-io/ente#3545](https://github.com/ente-io/ente/pull/3545) is but maybe we should try to only backport the fix to 24.11 and decide later if we want to update to 4.1.x?

I created a new PR for just backporting the security fix: https://github.com/NixOS/nixpkgs/pull/363985
