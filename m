From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Fri, 26 Jun 2026 11:55:33 +0000
Message-ID: <287308.c4809347128@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4809347128
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think my opinion might have changed a bit in the last year. 🤔
> 
> I'm not sure what this means. :)

I'm apparently now also opposing the frontend.

> The discussions at the sprint indicated everyone being happy to maintain networking.* as an abstraction. Are you saying networking.* should be removed completely? I guess that would be an option as well.

I'm wary about having a `networking.backend` option that requires parity among multiple implementations and responsive maintainers which we haven't always had in the past. Or if someone wanted to add an option they'd now be forced to build it for multiple backends or create the relevant asserts.

> In my experience this can layer nicely if we don't overcomplicate it.

And this is the part that requires not only proper design but also active gatekeepers, that block requests that go overboard.
