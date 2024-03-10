From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 13:14:38 +0000
Message-ID: <292993.c1987226081@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1987226081
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... would you mind trying out if adding [2da789a](https://github.com/NixOS/nixpkgs/commit/2da789a409c67c99c7e7b27730256d42f10a5601) to `.git-blame-ignore-revs` helps to retain a bit of the history of the previous file?
> 
> No idea if that works out, but maybe worth a try?

I think that's a great idea, not sure whether to wait to do this in a second PR (maybe in the follow up cleanup PR), once this is merged, to avoid having to change the commit hash.

> Anyways, I like that change and the fact that we got a few cleanups ready without any rebuilds.
> 
> Will let a few other people review as well before merging. cc @marsam @thoughtpolice @ivan

:+1:
