From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: update pg_query to 4.2.3; fix build
Date: Fri, 10 Nov 2023 20:24:56 +0000
Message-ID: <266597.c1806387298@nixpkgs.nixlore.dev>
In-Reply-To: <266597@nixpkgs.nixlore.dev>
References: <266597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266597#issuecomment-1806387298
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @robert-manchester thank you for looking into this.
> > please create an issue or even better pull request upstream. You then can reference a patch from upstream pull request here. Just trying to avoid divergence of nixpkgs with upstream.
> 
> thanks! i do not understand your request. the upstream owner and maintainer is listed as a reviewer. i am puzzled how a patch would work in this situation and this PR seems plenty adequate to me -- i do not plan to do anything further but am happy to close this PR if it is not sufficient.

usually a pull request is created upstream. In this case more correct would be to patch `Gemfile`, as it lists requirements for `pg_query` that differ from whats listed in `sqlint.gemspec`. If that PR gets accepted upstream, then there is nothing that  needs to be done in nixpkgs. Often however while waiting for upstream, nixpkgs PR with patches from upstream PR is created and merged.

In this case package maintainer is also an upstream owner.  So I guess we can wait to see what @purcell says.

But hopefully "upstream first, when possible" approach makes sense. ideally nixpkgs contains less differences from upstream.
