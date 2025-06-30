From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Mon, 30 Jun 2025 07:44:44 +0000
Message-ID: <421104.c3018134044@nixpkgs.nixlore.dev>
In-Reply-To: <421104@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#issuecomment-3018134044
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After doing a narrow-focused "compression" pass we could then "zoom out" and rethink whether all paragraphs or sections are even needed at all in a followup PR.

Yes, that would be good. First - I need to be aware of all the sections, so that's why I am trying to read them and shorten them as is.
 
> Stripping trailing `/` from urls may save a byte, but the resulting url is semantically different (A trailing slash usually implies `/index`). Stripping the trailing slash usually causes the server to have to redirect the user, increasing latency. Servers that don't rewrite the url and which make use of relative urls may even break.

I had not considered redirects. Will revert those. Not a readability thing anyway, just my inner nerd...
