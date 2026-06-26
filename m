From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Fri, 26 Jun 2026 06:33:39 +0000
Message-ID: <287308.c4806963274@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4806963274
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The discussions at the sprint indicated everyone being happy to maintain `networking.*` as an abstraction. Are you saying `networking.*` should be removed completely? I guess that would be an option as well.

I think there is a place for this kind of abstraction - without having to go overboard with it, to help people bootstrap on / get into NixOS without having to initially decide which network stack to go to and then have the ability for a graceful migration and leveraging the full power of their committed stack when they want to. In my experience this can layer nicely if we don't overcomplicate it.

> > > Are there still plans to remove scripted networking?
> 
> > At least the backend.
> 
> I think my opinion might have changed a bit in the last year. 🤔

I'm not sure what this means. :)
