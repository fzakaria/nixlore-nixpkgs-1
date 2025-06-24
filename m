From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Tue, 24 Jun 2025 19:52:48 +0000
Message-ID: <419654.c3001682148@nixpkgs.nixlore.dev>
In-Reply-To: <419654@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#issuecomment-3001682148
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The _size_ of the workflow step is starting to make me uncomfortable... maybe we can consider moving it into `ci/` in another PR, although that'd mean introducing a sparse checkout into this job 😦
> 
> TBH, even moving the logic out of the workflow won't help _much_ for testing or maintaining it... It is so tightly coupled to the reality of github's APIs and nixpkgs' scale. So probably not worth it.

I fully agree, but it would only be worth it, if this script could be run locally. I went that way once, but then wasn't satisfied with the surrounding infrastructure one would need (package.json, a way to install the deps into node_modules, wrapper for some of the actions/github-script stuff). So yeah.. I don't have a solution for this, so far.
