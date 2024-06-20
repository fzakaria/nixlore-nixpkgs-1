From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: fix build, move to by-name
Date: Thu, 20 Jun 2024 13:38:00 +0000
Message-ID: <321236.c2180726611@nixpkgs.nixlore.dev>
In-Reply-To: <321236@nixpkgs.nixlore.dev>
References: <321236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321236#issuecomment-2180726611
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, that's too bad, we're not really fixing the build as both Electrons are EOL...
> Electron 30 does seem preferable in this case, I think.

But then, we're not fixing the process. And there's the issue of application not working properly still.
The fix has to come from upstream. We don't have a good fix here.
I'd keep format right and seek a fix at upstream.
Also, whoever wants to still use this package can add the security exception.

I'd favor keeping package right.

@wegank What do we do?
