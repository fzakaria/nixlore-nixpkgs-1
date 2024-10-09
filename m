From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 09 Oct 2024 19:29:26 +0000
Message-ID: <347222.c2403277392@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2403277392
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hey I seems to have a build failure :
> > ```shell
> > ➜ nix run nixpkgs#nixpkgs-review -- pr --print-result 347222 --no-shell
> > [...]
> > 
> > [1/0/2 built] building zen-browser-unwrapped-1.0.1-a.7 (buildPhase): 00:22:21 Javascript error: chome://browser/content/parent/ext-browser.js, line: TypeError: currentTab.linkedBrowser is null 
> > ```
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> > Does someone got the same ? The thing is the build seems to be stuck forever in this state
>
> How powerful is the system you are building this on? It's not uncommon for the output to become "stuck" and not print anything for awhile, especially on lower-end systems.

Well, I am not really on lower-end gear (Ryzen 9 5900X, 32 Go of RAM) but good news, the build is continuing.
I have waited something like 10 mins (wtf was the build doing) and now its continuing

1 package built:
zen-browser-unwrapped

Result of `nixpkgs-review pr 347222` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zen-browser-unwrapped
