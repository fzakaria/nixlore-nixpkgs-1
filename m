From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.4.1 -> 2024.6.4
Date: Tue, 22 Jul 2025 17:50:47 +0000
Message-ID: <424713.c3104093508@nixpkgs.nixlore.dev>
In-Reply-To: <424713@nixpkgs.nixlore.dev>
References: <424713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424713#issuecomment-3104093508
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FYI we're releasing 2024.6.4 on Tuesday with a security fix
> 
> What about nixos-25.05? Is there any advisory? Patches we can backport?

I should've mentioned. AFAICT 2025.2 (which is the version on 25.05) is not affected.

The patch is https://github.com/goauthentik/authentik/commit/7a4c6b9b50f8b837133a7a1fd2cb9b7f18a145cd and the advisory https://github.com/advisories/GHSA-9g4j-v8w5-7x42
