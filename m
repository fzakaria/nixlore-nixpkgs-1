From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Wed, 15 Jul 2026 12:23:18 +0000
Message-ID: <287308.c4980524021@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4980524021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm apparently now also opposing the frontend.
> 
> Are we still agreeing that people should be able to run different network config stacks?

I absolutely agree that people should be able to mix and match different network config stacks on the same host even.

> If we do not have a frontend, then basically all back-references to any specific
implementations will lead to fraction and or make alternative stacks completely unviable.

A generic introspection of the network configuration can get complicated fast, especially because we don't lock the user into a generic interface. Introspection is great, but would need to be built individually downstream in my scenario.
